From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst-preview: 0.9.2 -> 0.10.5
Date: Tue, 16 Jan 2024 08:48:33 +0000
Message-ID: <281245.rc1453099913@nixpkgs.nixlore.dev>
In-Reply-To: <281245.patch.d9097c0a2b8d@nixpkgs.nixlore.dev>
References: <281245@nixpkgs.nixlore.dev> <281245.patch.d9097c0a2b8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281245#discussion_r1453099913
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst-preview/package.nix b/pkgs/by-name/ty/typst-preview/package.nix
> @@ -1,41 +1,35 @@
> [...]
>  
>      offlineCache = fetchYarnDeps {
>        yarnLock = "${frontendSrc}/yarn.lock";
> -      hash = "sha256-7a7/UOfau84nLIAKj6Tn9rTUmeBJ7rYDFAdr55ZDLgA=";
> +      hash = "sha256-6e3UNd8gIBnTtllpo/1AC1XzeZ88rdUiechoQfo5V1Y=";
>      };
>  
> +    packageResolutions = { typst-dom = dom; };

Can we define `dom` just before using it? It's easier to read and understand.
