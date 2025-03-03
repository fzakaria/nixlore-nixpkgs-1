From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/glitchtip: init module
Date: Mon, 03 Mar 2025 22:56:36 +0000
Message-ID: <386013.rc1978356452@nixpkgs.nixlore.dev>
In-Reply-To: <386013.patch.b8b8b735286f@nixpkgs.nixlore.dev>
References: <386013@nixpkgs.nixlore.dev> <386013.patch.b8b8b735286f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386013#discussion_r1978356452
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/celery-batches/default.nix b/pkgs/development/python-modules/celery-batches/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-w7k8VPtJf9VRB8lJC/ENk3kIMPITd+qRIXm1KrCktgc=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ celery ];
> +

```suggestion

  # requires a running celery
  doCheck = false;

```
