From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Mon, 25 Mar 2024 14:18:51 +0000
Message-ID: <284010.c2018112008@nixpkgs.nixlore.dev>
In-Reply-To: <284010@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-2018112008
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Check any other desktop file and you will see the path is not hard coded.

Sure, let's have a look....
```
$ cat /home/user/.local/state/nix/profiles/profile/share/applications/net.maunium.gomuks.desktop.desktop
[Desktop Entry]
Categories=Network;Chat
Comment=A terminal based Matrix client written in Go
Exec=/nix/store/gg1drv4c5rp1x687j6xs0qga1mccap6l-gomuks-0.3.0/bin/gomuks
GenericName=Matrix client
Name=Gomuks
Terminal=true
Type=Application
Version=1.4
```
