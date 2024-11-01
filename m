From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schemat: init at 0.2.9-unstable-2024-08-20
Date: Fri, 01 Nov 2024 14:29:02 +0000
Message-ID: <336329.rc1825886603@nixpkgs.nixlore.dev>
In-Reply-To: <336329.patch.6cd8512e7b66@nixpkgs.nixlore.dev>
References: <336329@nixpkgs.nixlore.dev> <336329.patch.6cd8512e7b66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336329#discussion_r1825886603
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/schemat/package.nix b/pkgs/by-name/sc/schemat/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "schemat";
> +    rev = "9dc2265aec54273c0abc8f60aba4c94408129006";
> +    hash = "sha256-2nIzM6qW4lJCF8vg3q4NaBSlO5HttRTYyLN5KQMoRVs=";
> +  };
> +
> +  cargoHash = "sha256-/CH3KFd4r2hwLu1UeEfpKknmIZ/Ls4/EtkLAs+EdSfk=";
> +
> +  RUSTC_BOOTSTRAP = true;

```suggestion
  env.RUSTC_BOOTSTRAP = "1";
```
