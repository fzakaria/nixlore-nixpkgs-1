From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sillytavern: init at 1.11.5
Date: Wed, 28 Feb 2024 13:28:15 +0000
Message-ID: <287908.rc1505965425@nixpkgs.nixlore.dev>
In-Reply-To: <287908.patch.3f57efd27607@nixpkgs.nixlore.dev>
References: <287908@nixpkgs.nixlore.dev> <287908.patch.3f57efd27607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287908#discussion_r1505965425
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sillytavern/package.nix b/pkgs/by-name/si/sillytavern/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +'';
> +
> +in
> +
> +
> +buildNpmPackage rec {
> +  pname = "sillytavern";
> +  version = "1.11.4";

Note that 1.11.5 [was just released](https://github.com/SillyTavern/SillyTavern/releases/tag/1.11.5).
