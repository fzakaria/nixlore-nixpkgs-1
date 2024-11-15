From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyfa: 2.60.2 -> 2.61.0
Date: Fri, 15 Nov 2024 18:27:36 +0000
Message-ID: <356168.c2479676927@nixpkgs.nixlore.dev>
In-Reply-To: <356168@nixpkgs.nixlore.dev>
References: <356168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356168#issuecomment-2479676927
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
pyfa-v2.61.0-linux.AppImage is now installed in /home/cholli/.cache/appimage-run/cd828c5541f7a6e7be6ec55b886914d87505d860af45f3c21d47a99cbebd4600
Traceback (most recent call last):
  File "/home/cholli/.cache/appimage-run/cd828c5541f7a6e7be6ec55b886914d87505d860af45f3c21d47a99cbebd4600/opt/pyfa/pyfa.py", line 27, in <module>
    import config
  File "/home/cholli/.cache/appimage-run/cd828c5541f7a6e7be6ec55b886914d87505d860af45f3c21d47a99cbebd4600/opt/pyfa/config.py", line 4, in <module>
    import wx
  File "/home/cholli/.cache/appimage-run/cd828c5541f7a6e7be6ec55b886914d87505d860af45f3c21d47a99cbebd4600/usr/local/lib/python3.11/dist-packages/wx/__init__.py", line 17, in <module>
    from wx.core import *
  File "/home/cholli/.cache/appimage-run/cd828c5541f7a6e7be6ec55b886914d87505d860af45f3c21d47a99cbebd4600/usr/local/lib/python3.11/dist-packages/wx/core.py", line 12, in <module>
    from ._core import *
ImportError: /lib/libcurl.so.4: version `CURL_OPENSSL_4' not found (required by /home/cholli/.cache/appimage-run/cd828c5541f7a6e7be6ec55b886914d87505d860af45f3c21d47a99cbebd4600/usr/local/lib/python3.11/dist-packages/wx/libwx_baseu_net-3.2.so.0)
```
This is the error i get while trying to run the appimage
