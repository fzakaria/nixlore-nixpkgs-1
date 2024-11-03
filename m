From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spiel: init at 0.5.1
Date: Sun, 03 Nov 2024 13:33:55 +0000
Message-ID: <345350.rc1826984017@nixpkgs.nixlore.dev>
In-Reply-To: <345350.patch.4a138241ed49@nixpkgs.nixlore.dev>
References: <345350@nixpkgs.nixlore.dev> <345350.patch.4a138241ed49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345350#discussion_r1826984017
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spiel/package.nix b/pkgs/by-name/sp/spiel/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  version = "0.5.1";
> +
> +  format = "pyproject";
> +
> +  src = fetchPypi {
> +    pname = "spiel";
> +    inherit version;
> +    sha256 = "sha256-5Xrc2X14RP0ik4IwB9RA1Uhp2OTjHn2/LT+LN3ZCNoc=";

```suggestion
    hash = "sha256-5Xrc2X14RP0ik4IwB9RA1Uhp2OTjHn2/LT+LN3ZCNoc=";
```
