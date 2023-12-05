From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linien: init at 1.0.0
Date: Tue, 05 Dec 2023 13:33:35 +0000
Message-ID: <269358.c1840804068@nixpkgs.nixlore.dev>
In-Reply-To: <269358@nixpkgs.nixlore.dev>
References: <269358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269358#issuecomment-1840804068
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I'm not able to reproduce the error.
```
nix-build -A linien-gui && ./result/bin/linien
/nix/store/qzkvk2w4laj5cvaf84pkmgz627gkbg56-linien-gui-1.0.0
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
linien_gui.app                 INFO     Starting Linien GUI
```
