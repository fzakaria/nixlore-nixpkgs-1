From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsjit: init at 1.3.0
Date: Thu, 15 Feb 2024 21:39:40 +0000
Message-ID: <281087.rc1491701896@nixpkgs.nixlore.dev>
In-Reply-To: <281087.patch.f55675fb07ed@nixpkgs.nixlore.dev>
References: <281087@nixpkgs.nixlore.dev> <281087.patch.f55675fb07ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281087#discussion_r1491701896
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnsjit/package.nix b/pkgs/by-name/dn/dnsjit/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "dnsjit";
> +  version = "1.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "DNS-OARC";
> +    repo = "dnsjit";
> +    rev = "03719c6538a019a9b3c857f0ff9d031208160027";
> +    sha256 = "sha256-NaJqrPWeTeCSnPGJUXn7vIGRRWwztxfbEI6Wb+q4/hc=";

please use the git tag instead of a revision and please change sha256 to hash because that's the more modern one. 
https://github.com/DNS-OARC/dnsjit/releases/tag/v1.3.0
