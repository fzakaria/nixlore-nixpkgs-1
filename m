From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] envision: add tests and missing dependencies
Date: Tue, 24 Dec 2024 15:44:40 +0000
Message-ID: <367711.rc1896837653@nixpkgs.nixlore.dev>
In-Reply-To: <367711.rc1896678827@nixpkgs.nixlore.dev>
References: <367711@nixpkgs.nixlore.dev> <367711.rc1896678827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367711#discussion_r1896837653
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/envision-unwrapped/package.nix b/pkgs/by-name/en/envision-unwrapped/package.nix
> @@ -40,11 +47,19 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-J1zctfFOyu+uLpctTiAe5OWBM7nXanzQocTGs1ToUMA=";
>    };
>  
> +  patches = [
> +    ./support-headless-cli.patch

In that case, we should probably wait for upstream to merge the changes.
