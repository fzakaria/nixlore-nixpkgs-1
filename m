From: "Zaechus" <Zaechus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devilutionx: 1.4.1 -> 1.5.2
Date: Sun, 14 Apr 2024 19:46:17 +0000
Message-ID: <303308.rc1564894736@nixpkgs.nixlore.dev>
In-Reply-To: <303308.rc1561865613@nixpkgs.nixlore.dev>
References: <303308@nixpkgs.nixlore.dev> <303308.rc1561865613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303308#discussion_r1564894736
X-GitHub-Login: Zaechus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/devilutionx/default.nix b/pkgs/games/devilutionx/default.nix
> @@ -21,67 +19,66 @@ let
> [...]
> -    rev = "37a2efb0b925df632299ef07dc78c0af5f6b4756";
> -    sha256 = "sha256-+o4ZTVqh4MDZES9m7mkfkMRlRDMBytDBuA0QIlnp73U=";
> +    rev = "d6c6a069a5041a3e89594c447ced3f15d77618b8";
> +    sha256 = "sha256-ttRJLfaGHzhS4jd8db7BNPWROCti3ZxuRouqsL/M5ew=";
> +  };
> +
> +  # breaks without this version
> +  SDL_audiolib = fetchurl {

added
