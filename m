From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nng: 1.9.0 -> 1.10
Date: Sun, 05 Jan 2025 23:16:02 +0000
Message-ID: <371117.rc1903358674@nixpkgs.nixlore.dev>
In-Reply-To: <371117.patch.e51eefa29bfe@nixpkgs.nixlore.dev>
References: <371117@nixpkgs.nixlore.dev> <371117.patch.e51eefa29bfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371117#discussion_r1903358674
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nn/nng/package.nix b/pkgs/by-name/nn/nng/package.nix
> @@ -10,13 +10,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "nng";
> -  version = "1.9.0";
> +  version = "1.10";

I double checked because the semver format changed. `1.10` is indeed correct
