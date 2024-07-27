From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.patchpy: init at 2.0.4
Date: Sat, 27 Jul 2024 06:27:23 +0000
Message-ID: <317377.rc1693885068@nixpkgs.nixlore.dev>
In-Reply-To: <317377.patch.0c3b0a27b911@nixpkgs.nixlore.dev>
References: <317377@nixpkgs.nixlore.dev> <317377.patch.0c3b0a27b911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317377#discussion_r1693885068
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/patchpy/default.nix b/pkgs/development/python-modules/patchpy/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "MatthewScholefield";
> +    repo = "patchpy";
> +    rev = "dcd673a0c2bf3f38e2b6b02e1a968be4f4d6c267";
> +    hash = "sha256-q5AaaNcf5HQ1OurzebuPiMTR44NMPxgSEiFzmcZqrFY=";
> +  };
> +
> +  build-system = [ setuptools hatchling ];

```suggestion
  build-system = [ hatchling ];
```
https://github.com/MatthewScholefield/patchpy/blob/dcd673a0c2bf3f38e2b6b02e1a968be4f4d6c267/pyproject.toml#L16
