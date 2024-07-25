From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mdformat-myst: init at 0.2.1
Date: Thu, 25 Jul 2024 15:36:04 +0000
Message-ID: <329919.rc1691680485@nixpkgs.nixlore.dev>
In-Reply-To: <329919.patch.cfecd1554d10@nixpkgs.nixlore.dev>
References: <329919@nixpkgs.nixlore.dev> <329919.patch.cfecd1554d10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329919#discussion_r1691680485
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mdformat-myst/default.nix b/pkgs/development/python-modules/mdformat-myst/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "executablebooks";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-0e4e52c95c437bee5d3a602d4566776d3f64e677e0db241fae5b4ad46ee1b558";
> +  };
> +
> +  nativeBuildInputs = [ flit-core ];

```suggestion
  build-system = [ flit-core ];
```
