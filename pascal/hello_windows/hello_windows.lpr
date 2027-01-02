program hello_windows;

{$mode delphi}{$H+}

uses
  Interfaces, // Required to initialize the LCL widgetset (GTK/Qt/WinAPI)
  Forms, StdCtrls, Controls, Dialogs, SysUtils;

type
  TEventHandler = class
    class procedure ButtonClicked(Sender: TObject);
  end;

var
  MainForm: TForm;
  ActionButton: TButton;
  InputEdit: TEdit;

class procedure TEventHandler.ButtonClicked(Sender: TObject);
begin
  ShowMessage('Entered text: ' + InputEdit.Text);
end;

begin
  Application.Initialize;

  // Create the main window
  Application.CreateForm(TForm, MainForm);
  MainForm.Caption := 'My First LCL App';
  MainForm.Width := 400;
  MainForm.Height := 200;
  MainForm.Position := poScreenCenter;

  // Create text input field
  InputEdit := TEdit.Create(MainForm);
  InputEdit.Parent := MainForm;
  InputEdit.Left := 20;
  InputEdit.Top := 30;
  InputEdit.Width := 340;
  InputEdit.Text := 'Type something here...';

  // Create button
  ActionButton := TButton.Create(MainForm);
  ActionButton.Parent := MainForm;
  ActionButton.Left := 20;
  ActionButton.Top := 80;
  ActionButton.Width := 150;
  ActionButton.Caption := 'Click me';
  ActionButton.OnClick := TEventHandler.ButtonClicked;

  Application.Run;
end.

