From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] WIP: archivebox: 0.7.2 -> 0.8.6rc3; nixos/archivebox: init
Date: Sat, 09 Nov 2024 20:45:37 +0000
Message-ID: <354836.rc1835521583@nixpkgs.nixlore.dev>
In-Reply-To: <354836.patch.2937b046dd1a@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev> <354836.patch.2937b046dd1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836#discussion_r1835521583
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/darker/default.nix b/pkgs/development/python-modules/darker/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +  flynt,
> +  isort,
> +  pygments,
> +  pytestCheckHook,
> +  pytest-kwparametrize,
> +  pip-requirements-parser,
> +  regex,
> +  pkgs,

```suggestion
  git,
```
