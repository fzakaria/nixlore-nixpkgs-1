From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Tue, 19 Aug 2025 02:04:45 +0000
Message-ID: <415184.rc2283879800@nixpkgs.nixlore.dev>
In-Reply-To: <415184.patch.6b27e449f90d@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev> <415184.patch.6b27e449f90d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#discussion_r2283879800
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snappy/default.nix b/pkgs/development/python-modules/snappy/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +  '';
> +
> +  build-system = [
> +    setuptools
> +    cython
> +    sphinx
> +    sphinx-rtd-theme
> +  ];

```suggestion
  ];
  
  nativeBuildInputs = [
    sphinxHook
    sphinx-rtd-theme
  ];

  sphinxRoot = "doc_src";
```
Re: `sphinxHook`. Actually implementing it.
