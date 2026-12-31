program TestRunner;

{$mode objfpc}{$H+}

uses
  {$IFDEF UNIX}cthreads,{$ENDIF}
  Classes, SysUtils, fpcunit, testregistry, consoletestrunner;

type
  TMathTests = class(TTestCase)
  published
    procedure TestAddition;
    procedure TestSubstraction;
  end;

procedure TMathTests.TestAddition;
begin
  AssertEquals(4, 2 + 2);
end;

procedure TMathTests.TestSubstraction;
begin
  AssertEquals(3, 8 - 5);
end;

var
  App: TTestRunner;
begin
  RegisterTest(TMathTests);
  App := TTestRunner.Create(nil);
  try
    App.Initialize;
    App.Run;
  finally
    App.Free;
  end;
end.

