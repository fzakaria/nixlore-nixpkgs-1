From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cyipopt: init at 1.5.0
Date: Wed, 16 Oct 2024 14:05:05 +0000
Message-ID: <349036.rc1803180782@nixpkgs.nixlore.dev>
In-Reply-To: <349036.patch.201b0b054e8d@nixpkgs.nixlore.dev>
References: <349036@nixpkgs.nixlore.dev> <349036.patch.201b0b054e8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349036#discussion_r1803180782
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cyipopt/default.nix b/pkgs/development/python-modules/cyipopt/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  buildInputs = [ ipopt ];
> +
> +  build-system = [
> +    cython
> +    numpy
> +    setuptools
> +  ];
> +

Could you add `numpy` to `dependencies`?
https://github.com/mechmotum/cyipopt/blob/9fe5b202d51294bfcc7b0d20d560eea49b2c344b/setup.py#L56-L58
