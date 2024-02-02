From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyemvue: init at 0.18.0
Date: Fri, 02 Feb 2024 00:34:11 +0000
Message-ID: <278804.rc1475376063@nixpkgs.nixlore.dev>
In-Reply-To: <278804.patch.0740d47320a7@nixpkgs.nixlore.dev>
References: <278804@nixpkgs.nixlore.dev> <278804.patch.0740d47320a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278804#discussion_r1475376063
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyemvue/default.nix b/pkgs/development/python-modules/pyemvue/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-s1Uuoiog3OkqOb6PSTqh79vgyLDGFIuZMCyQKH+qG3g=";
> +  };
> +
> +  nativeBuildInputs = [
> +    hatchling
> +    build

```suggestion
```

We always provide `build`, so you can drop it.
