From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yanic: init at 1.5.0
Date: Wed, 24 Jan 2024 19:01:04 +0000
Message-ID: <283528.rc1465414009@nixpkgs.nixlore.dev>
In-Reply-To: <283528.rc1465382193@nixpkgs.nixlore.dev>
References: <283528@nixpkgs.nixlore.dev> <283528.rc1465382193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283528#discussion_r1465414009
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yanic/package.nix b/pkgs/by-name/ya/yanic/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +buildGoModule rec {
> +  pname = "yanic";
> +  version = "1.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "FreifunkBremen";
> +    repo = "yanic";
> +    rev = "c19c1aed1b237480895e50f0bd50e6ff3758fadd";

Good point, Thanks!
