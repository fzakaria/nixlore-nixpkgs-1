From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninvaders: init at 0.1.1
Date: Tue, 26 Nov 2024 17:38:05 +0000
Message-ID: <359342.rc1858980812@nixpkgs.nixlore.dev>
In-Reply-To: <359342.r2462280336@nixpkgs.nixlore.dev>
References: <359342@nixpkgs.nixlore.dev> <359342.r2462280336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359342#discussion_r1858980812
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ninvaders/ninvaders.nix b/pkgs/games/ninvaders/ninvaders.nix
> @@ -0,0 +1,78 @@
> [...]
> +  pname = "ninvaders";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "TheZ3ro";
> +    repo = "ninvaders";
> +    rev = "master";
> +    sha256 = "091n36vp0c43jgmdfigx24yjk2w67myb89h2zkh26z75f1y6lr41";

Use SRI hashes (convert with `nix hash convert --hash-algo sha256 <hash>`)
```suggestion
    hash = "sha256-gWRqfHDlfCPg/AImtHw9hospPRH9Rdfqk4MwcLcZNiQ=";
```
