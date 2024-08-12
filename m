From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.textblob: init at 0.18.0
Date: Mon, 12 Aug 2024 15:03:02 +0000
Message-ID: <334134.rc1713953478@nixpkgs.nixlore.dev>
In-Reply-To: <334134.patch.dfd7c6738445@nixpkgs.nixlore.dev>
References: <334134@nixpkgs.nixlore.dev> <334134.patch.dfd7c6738445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334134#discussion_r1713953478
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textblob/default.nix b/pkgs/development/python-modules/textblob/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    hash = "sha256-gTHFLGMLzfYdBMNZ+TnJjVuDagH7oiTZ564i/CdODMs=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    setuptools
> +    flit-core
> +    nltk
> +  ];

```suggestion
  build-system = [ flit-core ];

  dependencies = [ nltk ];
```
