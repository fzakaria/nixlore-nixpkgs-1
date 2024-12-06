From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {gama-tui,gocovsh,golds,pkgsite,tcount}: init
Date: Fri, 06 Dec 2024 14:31:05 +0000
Message-ID: <358316.rc1873431237@nixpkgs.nixlore.dev>
In-Reply-To: <358316.patch.97748fc9a517@nixpkgs.nixlore.dev>
References: <358316@nixpkgs.nixlore.dev> <358316.patch.97748fc9a517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358316#discussion_r1873431237
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gama-tui/package.nix b/pkgs/by-name/ga/gama-tui/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +buildGoModule rec {
> +  pname = "gama-tui";
> +  version = "1.1.4-unstable-2024-09-05";
> +
> +  src = fetchFromGitHub {
> +    owner = "termkit";
> +    repo = "gama";
> +    rev = "5063d35e48f3118fa793965fcbb931ef3b330f02";

Why is the release version not enough?
