From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nixpkgs-updaters-library: init at 1.0.2
Date: Mon, 27 Jan 2025 10:24:16 +0000
Message-ID: <376386.rc1930293001@nixpkgs.nixlore.dev>
In-Reply-To: <376386@nixpkgs.nixlore.dev>
References: <376386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376386#discussion_r1930293001
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nupd/default.nix b/pkgs/development/python-modules/nupd/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  disabled = pythonOlder "3.12";
> +
> +  src = fetchFromGitHub {
> +    owner = "PerchunPak";
> +    repo = "nixpkgs-updaters-library";
> +    tag = "v${version}";
> +    hash = "sha256-/hCtWTVasjWUSJzsBxbWNuBPGzaT0r8ukWL5g3G2q3Q=";

```suggestion
    hash = "";
```
