From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pre-commit-po-hooks: init at 1.7.3
Date: Thu, 07 Nov 2024 10:24:32 +0000
Message-ID: <295568.rc1832431019@nixpkgs.nixlore.dev>
In-Reply-To: <295568.patch.b9fe3c3e1f3d@nixpkgs.nixlore.dev>
References: <295568@nixpkgs.nixlore.dev> <295568.patch.b9fe3c3e1f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295568#discussion_r1832431019
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pre-commit-po-hooks/default.nix b/pkgs/development/python-modules/pre-commit-po-hooks/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mondeja";
> +    repo = "pre-commit-po-hooks";
> +    rev = "v${version}";
> +    hash = "sha256-wTmcV8KkoQLuK4EWDt0pbp+EQJRatxnQYeBfikK+vlA=";
> +  };
> +
> +  nativeBuildInputs = [ pytestCheckHook ];

```suggestion
  nativeCheckInputs = [ pytestCheckHook ];
```
