From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NWJS OSX ARM cpu support
Date: Mon, 15 Jul 2024 21:34:54 +0000
Message-ID: <327195.rc1678422948@nixpkgs.nixlore.dev>
In-Reply-To: <327195.patch.6b7b293477bc@nixpkgs.nixlore.dev>
References: <327195@nixpkgs.nixlore.dev> <327195.patch.6b7b293477bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327195#discussion_r1678422948
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
> @@ -1,146 +1,169 @@
> [...]
> -, pango
> -, sdk ? false
> -, sqlite
> -, stdenv
> -, systemd
> -, udev
> -, wrapGAppsHook3
> -, xorg

Please remove this formatting change as it is not relevant to this pr.
