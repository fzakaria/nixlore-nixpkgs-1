From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-mellow-themes: init at 0-unstable-2024-11-11
Date: Sat, 23 Nov 2024 14:22:28 +0000
Message-ID: <355185.c2495495647@nixpkgs.nixlore.dev>
In-Reply-To: <355185@nixpkgs.nixlore.dev>
References: <355185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355185#issuecomment-2495495647
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested by:
```
$ nix-build -A fcitx5-mellow-themes
$ mkdir -p ~/.local/share/fcitx5 ~/.config/fcitx5/conf
$ ln -s $(readlink result)/share/fcitx5/themes ~/.local/share/fcitx5/themes
$ echo 'Theme=mellow-wechat' > ~/.config/fcitx5/conf/classicui.conf
$ nix-shell --run fcitx5
```

lovely themes :)
