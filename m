From: "NullTxt" <NullTxt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ida-free fails to launch
Date: Thu, 02 May 2024 15:49:51 +0000
Message-ID: <306602.c2090860266@nixpkgs.nixlore.dev>
In-Reply-To: <306602@nixpkgs.nixlore.dev>
References: <306602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306602#issuecomment-2090860266
X-GitHub-Login: NullTxt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey there. Thanks for the report! I cannot reproduce this on my end. (running on wayland)
> 
> Looking at the relevant [wiki page](https://nixos.wiki/wiki/Qt), it seems that you could launch the application with `QT_DEBUG_PLUGINS=1` to see where QT looks for the platform plugins. For now, I can't think of anything else I could do with the information provided.

https://pastes.dev/To539c3K3p
Issue seems to be: `Cannot load library /nix/store/y3qcljhcp4maxw99qk83ncf22rpbmfg1-qtbase-5.15.12-bin/lib/qt-5.15.12/plugins/platforms/libqxcb.so: (/nix/store/y3qcljhcp4maxw99qk83ncf22rpbmfg1-qtbase-5.15.12-bin/lib/qt-5.15.12/plugins/platforms/../../../../../y3w2wzj83525frlak51nmjsvj2xialw0-qtbase-5.15.12/lib/libQt5DBus.so.5: undefined symbol: _ZTI7QObject, version Qt_5)`
