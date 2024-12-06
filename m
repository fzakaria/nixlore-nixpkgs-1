From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {gama-tui,gocovsh,golds,pkgsite,tcount}: init
Date: Fri, 06 Dec 2024 18:03:20 +0000
Message-ID: <358316.rc1873795782@nixpkgs.nixlore.dev>
In-Reply-To: <358316.rc1873431237@nixpkgs.nixlore.dev>
References: <358316@nixpkgs.nixlore.dev> <358316.rc1873431237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358316#discussion_r1873795782
X-GitHub-Login: phanirithvij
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

I honestly don't remember, I was using unstable version for a while locally.

changed to tagged release
