From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nezha: 0.20.3 -> 1.9.5; nezha-agent: 0.20.5 -> 1.9.2; nixos/nezha-agent: refactor
Date: Wed, 04 Dec 2024 17:49:22 +0000
Message-ID: <361515.rc1870020862@nixpkgs.nixlore.dev>
In-Reply-To: <361515.rc1868657637@nixpkgs.nixlore.dev>
References: <361515@nixpkgs.nixlore.dev> <361515.rc1868657637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361515#discussion_r1870020862
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nezha/adminFrontend.nix b/pkgs/by-name/ne/nezha/adminFrontend.nix
> @@ -0,0 +1,40 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "nezha-admin-frontend";
> +  version = "1.0.15";
> +
> +  src = fetchFromGitHub {
> +    owner = "nezhahq";
> +    repo = "admin-frontend";
> +    rev = "refs/tags/v${version}";

https://github.com/NixOS/nixpkgs/pull/355973
In fact, `refs/tags/` is a way to avoid ambiguity.
