From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastf1: init at 3.6.0
Date: Tue, 05 Aug 2025 21:37:14 +0000
Message-ID: <418309.rc2255400236@nixpkgs.nixlore.dev>
In-Reply-To: <418309.patch.f04dd1871e5d@nixpkgs.nixlore.dev>
References: <418309@nixpkgs.nixlore.dev> <418309.patch.f04dd1871e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418309#discussion_r2255400236
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastf1/default.nix b/pkgs/development/python-modules/fastf1/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    rev = "bc032923c5ccb5ccb693fc238a0949d8afaae139";
> +    hash = "sha256-lXXTD++mnG1iMP2r6y7czf9hXtC4niDiCVMitPGHQ5c";
> +  };
> +
> +  nativeBuildInputs = [
> +    hatchling
> +    hatch-vcs
> +  ];

For python derivation, we use `build-system` and `dependencies` to separate them
```suggestion
  build-system = [
    hatchling
    hatch-vcs
  ];
```
