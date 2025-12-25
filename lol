import sys
from PySide6.QtWidgets import (QApplication, QWidget, QMessageBox,
                              QVBoxLayout, QLabel, QLineEdit,
                              QPushButton, QGridLayout)

class LoginWindow(QWidget):
    def __init__(self):
        super().__init__()
        self.setWindowTitle("авторизация")
        self.setFixedSize(400, 300)
        layout = QVBoxLayout(self)
        layout.addWidget(QLabel("<h2>авторизация</h2>"))
        layout.addWidget(QLabel("логин:"))
        self.log_input = QLineEdit()
        self.log_input.setPlaceholderText("введите логин")
        layout.addWidget(self.log_input)
        layout.addWidget(QLabel("пароль:"))
        self.pass_input = QLineEdit()
        self.pass_input.setPlaceholderText("введите пароль")
        self.pass_input.setEchoMode(QLineEdit.Password)
        layout.addWidget(self.pass_input)
        self.login_btn = QPushButton("войти")
        self.login_btn.clicked.connect(self.check_login)
        layout.addWidget(self.login_btn)
    def check_login(self):
        if self.log_input.text() == "123" and self.pass_input.text() == "123":
            self.close()
            main_window = MainWindow()
            main_window.show()
        else:
            QMessageBox.warning(self, "ошибка", "неверный логин/пароль")

class MainWindow(QWidget):
    def __init__(self):
        super().__init__()
        self.setWindowTitle("chill coffe")
        self.setGeometry(100, 100, 800, 600)
        layout = QVBoxLayout(self)
        layout.addWidget(QLabel("<h1>товары</h1>"))

        grid = QGridLayout()

        for i in range(6):
            product_widget = QWidget()
            product_layout = QVBoxLayout(product_widget)
            product_layout.addWidget(QLabel(f"<b>товар {i+1}</b>"))
            product_layout.addWidget(QLabel(f"цена: {(i+1)*100} руб."))
            product_layout.addWidget(QLabel(f"вес: {i+1}00 г"))
            product_layout.addWidget(QLabel("вкусно"))
            buy_btn = QPushButton("Купить")
            buy_btn.clicked.connect(lambda checked, num=i+1: self.buy_product(num))
            product_layout.addWidget(buy_btn)
            row = i // 3
            col = i % 3
            grid.addWidget(product_widget, row, col)
        layout.addLayout(grid)
    def buy_product(self, product_num):
        QMessageBox.information(self, "покупка", f"Товар {product_num} добавлен в корзину!")

if __name__ == "__main__":
    app = QApplication(sys.argv)
    window = LoginWindow()
    window.show()
    sys.exit(app.exec())
