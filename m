From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chasemapper: init at 1.5.3
Date: Sat, 26 Apr 2025 19:54:48 +0000
Message-ID: <400088.rc2061572712@nixpkgs.nixlore.dev>
In-Reply-To: <400088.rc2061563612@nixpkgs.nixlore.dev>
References: <400088@nixpkgs.nixlore.dev> <400088.rc2061563612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400088#discussion_r2061572712
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cusfpredict/default.nix b/pkgs/development/python-modules/cusfpredict/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "darksidelemm";
> +    repo = "cusf_predictor_wrapper";
> +    rev = "f4352834a037e3e2bf01a3fd7d5a25aa482e27c6";
> +    hash = "sha256-C8/5x8tim6s0hWgCC7LpN1hesdVME5kpQFqDTEyXHtg=";
> +  };
> +
> +  pythonImportsCheck = [ "cusfpredict" ];
> +

I'm not a python developer either... but basically, each Python derivation explicitly mention a note when no tests are triggered (`doCheck = false;`).
Can you please check if the Python project you're trying to add in here contains tests? And if yes, please have a look at other Python derivations to get some inspirations.
