From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osmium-tool: fix build with gcc14
Date: Tue, 07 Jan 2025 09:23:35 +0000
Message-ID: <370549.rc1905150312@nixpkgs.nixlore.dev>
In-Reply-To: <370549.rc1903245166@nixpkgs.nixlore.dev>
References: <370549@nixpkgs.nixlore.dev> <370549.rc1903245166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370549#discussion_r1905150312
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osmium-tool/package.nix b/pkgs/by-name/os/osmium-tool/package.nix
> @@ -25,6 +26,18 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-DObqbzdPA4RlrlcZhqA0MQtWBE+D6GRD1pd9U4DARIk=";
>    };
>  
> +  patches = [
> +    # https://github.com/osmcode/osmium-tool/issues/276

Thanks @das-g . Applied.
