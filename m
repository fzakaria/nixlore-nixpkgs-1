From: "PlushIrony" <PlushIrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xppen_{3,4}: init at {3.4.9-240607,4.0.7-250117}; nixos/xppen: init
Date: Fri, 08 Aug 2025 09:49:58 +0000
Message-ID: <351647.c3167271708@nixpkgs.nixlore.dev>
In-Reply-To: <351647@nixpkgs.nixlore.dev>
References: <351647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351647#issuecomment-3167271708
X-GitHub-Login: PlushIrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird
That worked to build however I am now having trouble launching the actual app. It says on the app proper that I need root permissions to run the driver.

https://github.com/user-attachments/assets/928b74ca-c206-4dac-99a3-fd4f71dae2a0

This is what I get in the terminal
```
╰─ PenTablet 
QLocale::English
QObject::connect: Incompatible sender/receiver arguments
        QDesktopWidget::primaryScreenChanged() --> MainWindow::onDeskScreenChanged(int)
QPixmap::scaled: Pixmap is a null pixmap
Function  EnumDisplay nScreenCount: 2
Device.AllScreen "All monitor(-1920,0,3840,1200)"
Device.Screen 1 : "Monitor1(0,0,1920,1080)"
Device.Screen 2 : "Monitor2(-1920,0,1920,1200)"
QObject::connect: No such slot MainWindow::on_radioButton_m_touch_clicked()
QObject::connect:  (sender name:   'radioButton_m_touch')
QObject::connect:  (receiver name: 'MainWindow')
QObject::connect: No such slot MainWindow::on_radioButton_m_wheel_clicked()
QObject::connect:  (sender name:   'radioButton_m_wheel')
QObject::connect:  (receiver name: 'MainWindow')
-------type: 2
hid_open_path Failed!
```
