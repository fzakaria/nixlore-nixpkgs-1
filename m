From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aerospace: init at 0.9.0-beta
Date: Fri, 30 Aug 2024 10:57:04 +0000
Message-ID: <299099.rc1738418715@nixpkgs.nixlore.dev>
In-Reply-To: <299099.patch.ed101dcd4f14@nixpkgs.nixlore.dev>
References: <299099@nixpkgs.nixlore.dev> <299099.patch.ed101dcd4f14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299099#discussion_r1738418715
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  src = fetchzip {
> +    url = "https://github.com/nikitabobko/aerospace/releases/download/v${ghReleaseVersion}/AeroSpace-v${ghReleaseVersion}.zip";
> +    hash = "sha256-UVNMjKPMUDuSKPMtLLBb3Lqu5Xocp9X99i+tPjktdbA=";
> +  };
> +
> +  unpackPhase = ''
> +    ls -lah $src/

```suggestion
```
Why are we listing the source files?
