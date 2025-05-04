From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sklearn-compat: init at 0.1.3, python3packages.imbalanced-learn: fix build
Date: Sun, 04 May 2025 12:30:45 +0000
Message-ID: <392405.rc2072605788@nixpkgs.nixlore.dev>
In-Reply-To: <392405.patch.f3ce83719f06@nixpkgs.nixlore.dev>
References: <392405@nixpkgs.nixlore.dev> <392405.patch.f3ce83719f06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392405#discussion_r2072605788
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sklearn-compat/default.nix b/pkgs/development/python-modules/sklearn-compat/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pname = "sklearn-compat";
> +  version = "0.1.3";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "sklearn-compat";
> +    repo = "sklearn-compat";
> +    rev = "refs/tags/${version}";

You can simply say:
```
tag = version;
```
