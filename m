From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentrack: 2022.3.0 -> 2023.3.0
Date: Thu, 04 Apr 2024 09:03:21 +0000
Message-ID: <267171.c2036600557@nixpkgs.nixlore.dev>
In-Reply-To: <267171@nixpkgs.nixlore.dev>
References: <267171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267171#issuecomment-2036600557
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the heads-up! I built it successfully now but ran into some problems:

If i set `Input = Easy Tracker 1.1, Output = FlightGear, Filter = Accela` and then hit the "Start" button i get `[/build/source/modules/highgui/src/window.cpp:1255] opencv: The function is not implemented. Rebuild the library with Windows, GTK+ 2.x or Cocoa support. If you are on Ubuntu or Debian, install libgtk2.0-dev and pkg-config, then re-run cmake or configure script at cvNamedWindow
Aborted (core dumped)` and the program crashes. 

If i select "libevdev joystich receiver" as the output i get 
```
Error occurred while loading protocol libevdev joystick receiver

libevdev call 'libevdev_uinput_create_from_device(dev, LIBEVDEV_UINPUT_OPEN_MANAGED, &uidev)' failed with error 'Permission denied'`.
```
