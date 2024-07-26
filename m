From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.patchpy: init at 2.0.4
Date: Fri, 26 Jul 2024 17:26:16 +0000
Message-ID: <317377.rc1693381532@nixpkgs.nixlore.dev>
In-Reply-To: <317377.patch.0c3b0a27b911@nixpkgs.nixlore.dev>
References: <317377@nixpkgs.nixlore.dev> <317377.patch.0c3b0a27b911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317377#discussion_r1693381532
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/patchpy/default.nix b/pkgs/development/python-modules/patchpy/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = "patchpy";
> +    rev = "dcd673a0c2bf3f38e2b6b02e1a968be4f4d6c267";
> +    hash = "sha256-q5AaaNcf5HQ1OurzebuPiMTR44NMPxgSEiFzmcZqrFY=";
> +  };
> +
> +  build-system = [ setuptools rye hatchling ];
> +
> +  dependencies = [ more-itertools pretalx ];

```suggestion
  dependencies = [ more-itertools ];
```
that seems like an error
