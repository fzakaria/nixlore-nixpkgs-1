From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Protonup-qt: Cannot mix incompatible Qt library (6.8.2) with this library (6.8.1)
Date: Mon, 07 Apr 2025 03:30:57 +0000
Message-ID: <396011.c2781931853@nixpkgs.nixlore.dev>
In-Reply-To: <396011@nixpkgs.nixlore.dev>
References: <396011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396011#issuecomment-2781931853
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updated to last version available in master branch of nixpkgs and still same problem:
```
$ protonup-qt
ProtonUp-Qt 2.12.0 by DavidoTek. Build Info: Official AppImage by DavidoTek.
Python 3.10.4 (main, Apr  2 2022, 09:04:19) [GCC 11.2.0], PySide 6.8.3
Platform: 0;38;2;126;186;228 https://github.com/NixOS/nixpkgs/issues, Linux-6.12.21-x86_64-with-glibc2.40
Cannot mix incompatible Qt library (6.8.2) with this library (6.8.3)
```
so i guess issue is still relevant
