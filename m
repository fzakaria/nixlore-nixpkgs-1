From: "eureka-cpu" <eureka-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gruvbox-plus-icon-pack: init at unstable-2023-11-07
Date: Wed, 08 Nov 2023 05:38:37 +0000
Message-ID: <266188.rc1386019423@nixpkgs.nixlore.dev>
In-Reply-To: <266188.rc1386015267@nixpkgs.nixlore.dev>
References: <266188@nixpkgs.nixlore.dev> <266188.rc1386015267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266188#discussion_r1386019423
X-GitHub-Login: eureka-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/gruvbox-plus-icon-pack/default.nix b/pkgs/data/icons/gruvbox-plus-icon-pack/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "gruvbox-plus-icon-pack";
> +  version = "4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "SylEleuth";
> +    repo = pname;
> +    rev = "refs/tags/v${version}";

This actually was causing the build to fail for me so I added in the `refs/tags/` and it worked
