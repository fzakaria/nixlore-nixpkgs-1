From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add beanhub-cli and deps
Date: Sun, 12 May 2024 17:37:51 +0000
Message-ID: <310655.rc1597681099@nixpkgs.nixlore.dev>
In-Reply-To: <310655.patch.34225aa06941@nixpkgs.nixlore.dev>
References: <310655@nixpkgs.nixlore.dev> <310655.patch.34225aa06941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310655#discussion_r1597681099
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beanhub-cli/default.nix b/pkgs/development/python-modules/beanhub-cli/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    repo = "beanhub-cli";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-vYBbaUVJAs+aIp6aQpJb62DEDxe/sQTzgOkjPq6ADoc=";
> +  };
> +
> +  buildInputs = [
> +    poetry-core
> +  ];

The input names seem to have changed, if I read [the docs](https://nixos.org/manual/nixpkgs/unstable/#buildpythonpackage-function) correctly this should be `build-system`.
