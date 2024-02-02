From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Fri, 02 Feb 2024 03:18:40 +0000
Message-ID: <285660.rc1475473941@nixpkgs.nixlore.dev>
In-Reply-To: <285660.rc1475463736@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev> <285660.rc1475463736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#discussion_r1475473941
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xppen/package.nix b/pkgs/by-name/xp/xppen/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +          --replace "/usr/share/icons/hicolor/256x256/apps/xppentablet.png" "xppentablet"
> +  '';
> +
> +  meta = with lib; {
> +    description = "XPPen driver";
> +    homepage = "https://www.xp-pen.com/";
> +    downloadPage = "https://www.xp-pen.com/download/";
> +    license = licenses.unfreeRedistributable;

Ill change the license tomorrow then
