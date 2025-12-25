import sys
from PySide6.QtWidgets import QApplication, QWidget, QMessageBox, QVBoxLayout, QLineEdit, QPushButton, QLabel

class Autoriz(QWidget):
    def __init__(self, parent=None):
        super().__init__(parent)
        self.setWindowTitle("Авторизация")
        self.setFixedSize(300, 200)

        layout = QVBoxLayout(self)

        layout.addWidget(QLabel("<h3>Вход в систему</h3>"))

        layout.addWidget(QLabel("Логин:"))
        self.log_input = QLineEdit()
        self.log_input.setPlaceholderText("Введите логин")
        layout.addWidget(self.log_input)

        layout.addWidget(QLabel("Пароль:"))
        self.pas_input = QLineEdit()
        self.pas_input.setPlaceholderText("Введите пароль")
        self.pas_input.setEchoMode(QLineEdit.Password)
        layout.addWidget(self.pas_input)

        self.input_btn = QPushButton("Войти")
        self.input_btn.clicked.connect(self.clicked_input)
        layout.addWidget(self.input_btn)

    def clicked_input(self):
        if self.log_input.text() == "" or self.pas_input.text() == "":
            QMessageBox.warning(self, "Warning", "Пустое поле", QMessageBox.Ok)
        else:
            if self.log_input.text() == "123" and self.pas_input.text() == "123":
                self.open_main_window()
            else:
                QMessageBox.warning(self, "Warning", "Неверный логин или пароль", QMessageBox.Ok)

    def open_main_window(self):
        self.main_window = Widget()
        self.main_window.show()
        self.close()

class Widget(QWidget):
    def __init__(self, parent=None):
        super().__init__(parent)
        self.setWindowTitle("Главное окно")
        self.setFixedSize(400, 300)

        layout = QVBoxLayout(self)
        layout.addWidget(QLabel("<h2>Добро пожаловать!</h2>"))
        layout.addWidget(QLabel("Вы успешно вошли в систему."))

if __name__ == "__main__":
    app = QApplication(sys.argv)
    widget = Autoriz()
    widget.show()
    sys.exit(app.exec())
