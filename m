From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.chonkie: init at 0.2.1.post1
Date: Sun, 01 Dec 2024 04:00:49 +0000
Message-ID: <360643.rc1864725028@nixpkgs.nixlore.dev>
In-Reply-To: <360643.patch.8550a67a8994@nixpkgs.nixlore.dev>
References: <360643@nixpkgs.nixlore.dev> <360643.patch.8550a67a8994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360643#discussion_r1864725028
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/model2vec/default.nix b/pkgs/development/python-modules/model2vec/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    jinja2
> +    numpy
> +    rich
> +    safetensors
> +    tokenizers
> +    tqdm
> +  ];
> +

```suggestion

  optional-dependencies = {
    dev = [
      black
      ipython
      mypy
      pre-commit
      pytest
      pytest-cov-stub
      ruff
    ];
    
    distutil = [
      torch
      transformers
      scikit-learn
    ];
    
    onnx = [
      onnx
      torch
    ];
  };

```
