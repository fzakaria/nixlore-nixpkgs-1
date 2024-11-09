From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] WIP: archivebox: 0.7.2 -> 0.8.6rc3; nixos/archivebox: init
Date: Sat, 09 Nov 2024 21:32:36 +0000
Message-ID: <354836.rc1835530594@nixpkgs.nixlore.dev>
In-Reply-To: <354836.patch.409745545e55@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev> <354836.patch.409745545e55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836#discussion_r1835530594
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sonic-client/default.nix b/pkgs/development/python-modules/sonic-client/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-/jJMc1RnBIjthIR/amcn08tfs2dcubYTltz1cg5aymY=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +  ];
> +

```suggestion
  doCheck = false; # no tests

```
