From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akkuPackages.chez-srfi: 0.0.0 -> 0.0.0-unstable-2024-10-31
Date: Thu, 14 Nov 2024 18:39:34 +0000
Message-ID: <355826.rc1842727368@nixpkgs.nixlore.dev>
In-Reply-To: <355826.rc1842056624@nixpkgs.nixlore.dev>
References: <355826@nixpkgs.nixlore.dev> <355826.rc1842056624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355826#discussion_r1842727368
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/akku/overrides.nix b/pkgs/tools/package-management/akku/overrides.nix
> @@ -17,18 +17,27 @@ in
> [...]
>        '';
> +      src = fetchFromGitHub {
> +        owner = "arcfide";
> +        repo = "chez-srfi";
> +        rev = "b424440b94037ace50fc8179f159b7e4c53e59e6";
> +        hash = "sha256-Qg8XveLObiD6bZJ3FQNAgbZepnQHcB2GC+wzh58I5mA=";
> +      };
> +      unpackPhase = "";

Then it's not worth it. We can leave it as is.
