From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itgmania: init at 0.9.0
Date: Thu, 14 Nov 2024 06:22:36 +0000
Message-ID: <355725.rc1841629918@nixpkgs.nixlore.dev>
In-Reply-To: <355725.patch.89cd194eb3e5@nixpkgs.nixlore.dev>
References: <355725@nixpkgs.nixlore.dev> <355725.patch.89cd194eb3e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355725#discussion_r1841629918
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/itgmania/package.nix b/pkgs/by-name/it/itgmania/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "itgmania";
> +  version = "0.9.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "itgmania";
> +    repo = "itgmania";
> +    rev = "v${version}";

can you use `finalAttrs.version`?
