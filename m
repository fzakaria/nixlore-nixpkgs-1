From: "Noname672" <Noname672@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcmanfm-qt: no window class name provided to `hyprland` window manager
Date: Thu, 20 Jun 2024 20:39:35 +0000
Message-ID: <306366.c2181519183@nixpkgs.nixlore.dev>
In-Reply-To: <306366@nixpkgs.nixlore.dev>
References: <306366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306366#issuecomment-2181519183
X-GitHub-Login: Noname672
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build a minimal example
```cpp
#include <qapplication.h>
#include <qpushbutton.h>

int main(int argc, char *argv[])
{
    QApplication test(argc, argv);
    QPushButton button ("test");
    button.show();

    return test.exec();
}
```
The app id is shown when build against qt5 but not qt6, it also shown when running under Xwayland regardless of qt version.
