From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dunst: init module
Date: Thu, 22 May 2025 15:55:07 +0000
Message-ID: <387511.rc2102903137@nixpkgs.nixlore.dev>
In-Reply-To: <387511.patch.99a0595240ec@nixpkgs.nixlore.dev>
References: <387511@nixpkgs.nixlore.dev> <387511.patch.99a0595240ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387511#discussion_r2102903137
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dunst/package.nix b/pkgs/by-name/du/dunst/package.nix

What's the point of `SYSCONFIG` edit? The original setup with `etc/xdg/dunst/dunstrc` works for me :tm: without changing the build flags.
