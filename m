From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.leanblueprint: init at 0.0.10
Date: Sun, 21 Jul 2024 18:52:53 +0000
Message-ID: <328918.rc1685794338@nixpkgs.nixlore.dev>
In-Reply-To: <328918.patch.bdb7b33b731d@nixpkgs.nixlore.dev>
References: <328918@nixpkgs.nixlore.dev> <328918.patch.bdb7b33b731d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328918#discussion_r1685794338
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/leanblueprint/default.nix b/pkgs/development/python-modules/leanblueprint/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  src = fetchFromGitHub {
> +    repo = "leanblueprint";
> +    owner = "PatrickMassot";
> +    rev = "v0.0.10";
> +    hash = "sha256-CUYdxEXgTf2vKDiOoeW4RV6tQ6prFhA4qMc0olZtZBM=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools ];

```suggestion
  build-system = [ setuptools ];
```
