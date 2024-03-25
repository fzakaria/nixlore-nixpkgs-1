From: "wackbyte" <wackbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrio-desktop: 8.0.0 -> 9.0.0
Date: Mon, 25 Mar 2024 21:12:14 +0000
Message-ID: <296454.rc1538246267@nixpkgs.nixlore.dev>
In-Reply-To: <296454.rc1538240749@nixpkgs.nixlore.dev>
References: <296454@nixpkgs.nixlore.dev> <296454.rc1538240749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296454#discussion_r1538246267
X-GitHub-Login: wackbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1144,6 +1144,7 @@ mapAliases ({
>    teleprompter = throw "teleprompter has been removed. reason: upstream dead and does not work with recent electron versions"; # Adedd 2024-03-14
>    tensile = throw "'tensile' has been replaced with 'rocmPackages.tensile'"; # Added 2023-10-08
>    testVersion = testers.testVersion; # Added 2022-04-20
> +  tetrio-desktop = TETR.IO; # Added 2024-03-25

I don't see why the package should be renamed either. If it is renamed, it seems odd to me for the stylization of the name to be preserved in the package name. `tetrio` would be preferable to me.
