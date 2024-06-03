From: "jdek" <jdek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix electron wrappers to use makeShellWrapper
Date: Mon, 03 Jun 2024 17:59:44 +0000
Message-ID: <316961.c2145809351@nixpkgs.nixlore.dev>
In-Reply-To: <316961@nixpkgs.nixlore.dev>
References: <316961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316961#issuecomment-2145809351
X-GitHub-Login: jdek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant seems to work for me:
```
$ nix run github:eclairevoyant/nixpkgs/electron-wrapper-fix#armcord
$ hyprctl clients | grep "initialClass: ArmCord" -C 5 | grep xwayland
	xwayland: 0
```
Thanks
