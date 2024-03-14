From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] catppuccin-kde: Do not patch install script, and add modified Lightly theme
Date: Thu, 14 Mar 2024 12:15:47 +0000
Message-ID: <294507.rc1524736780@nixpkgs.nixlore.dev>
In-Reply-To: <294507.patch.b323efd04330@nixpkgs.nixlore.dev>
References: <294507@nixpkgs.nixlore.dev> <294507.patch.b323efd04330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294507#discussion_r1524736780
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-kde/default.nix b/pkgs/data/themes/catppuccin-kde/default.nix
> @@ -2,23 +2,54 @@
>  , stdenvNoCC
>  , fetchFromGitHub
>  , fetchpatch

I believe `fetchpatch` is an unused import
