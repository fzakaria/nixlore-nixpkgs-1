From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immer: 0.8.0 -> 0.8.1; add update script
Date: Sun, 02 Feb 2025 20:56:04 +0000
Message-ID: <376457.rc1938577926@nixpkgs.nixlore.dev>
In-Reply-To: <376457.rc1938474116@nixpkgs.nixlore.dev>
References: <376457@nixpkgs.nixlore.dev> <376457.rc1938474116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376457#discussion_r1938577926
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immer/package.nix b/pkgs/by-name/im/immer/package.nix
> @@ -1,25 +1,33 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-Tyj2mNyLhrcFNQEn4xHC8Gz7/jtA4Dnkjtk8AAXJEw8=";
>    };
>  
> -  nativeBuildInputs = [ cmake ];
> +  nativeBuildInputs = [
> +    cmake
> +    catch2

can i drop it from nativeBuildInputs then, or does it do build-time checks or something?
