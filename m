From: "shad0wcrawl3r" <shad0wcrawl3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoho-mail: init
Date: Thu, 07 Mar 2024 16:44:12 +0000
Message-ID: <291451.rc1516496504@nixpkgs.nixlore.dev>
In-Reply-To: <291451.rc1511302781@nixpkgs.nixlore.dev>
References: <291451@nixpkgs.nixlore.dev> <291451.rc1511302781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291451#discussion_r1516496504
X-GitHub-Login: shad0wcrawl3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoho-mail/package.nix b/pkgs/by-name/zo/zoho-mail/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +, appimageTools
> +, fetchurl
> +
> +}:
> +appimageTools.wrapType2  rec  {
> +  pname = "zoho-mail";
> +  version = "1.6.1";
> +

Since I copied the package.nix from my impementation of clickup, I never bothered to change the extraPkgs from the `extraPkgs = pkgs: with pkgs; [ xorg.libxkbfile alsa-lib dbus-glib gtk3 nss gnused libdbusmenu-gtk3 ];` that the clickup's package.nix had.
