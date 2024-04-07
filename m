From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tere: 1.5.0 -> 1.5.1-unstable-2024-04-01
Date: Sun, 07 Apr 2024 04:33:53 +0000
Message-ID: <298527.rc1554813939@nixpkgs.nixlore.dev>
In-Reply-To: <298527.patch.36e4dfdaac2f@nixpkgs.nixlore.dev>
References: <298527@nixpkgs.nixlore.dev> <298527.patch.36e4dfdaac2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298527#discussion_r1554813939
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tere/default.nix b/pkgs/tools/misc/tere/default.nix
> @@ -2,16 +2,21 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "tere";
> -  version = "1.5.0";
> +  version = "1.5.1_git-ef69b8";

This should be called `1.5.1-unstable-2024-01-18` (see [naming conventions](https://github.com/NixOS/nixpkgs/blob/9196be74d30ac84c2d19d35923c825839a05ac2f/pkgs/README.md?plain=1#L351-L353))
