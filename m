From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python package fixes
Date: Tue, 14 May 2024 13:56:16 +0000
Message-ID: <311156.rc1600091413@nixpkgs.nixlore.dev>
In-Reply-To: <311156.patch.0e17d6807174@nixpkgs.nixlore.dev>
References: <311156@nixpkgs.nixlore.dev> <311156.patch.0e17d6807174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311156#discussion_r1600091413
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cgroup-utils/default.nix b/pkgs/development/python-modules/cgroup-utils/default.nix
> @@ -1,30 +1,34 @@
> [...]
>    version = "0.8";
>    format = "setuptools";
>    pname = "cgroup-utils";
>  
> -  buildInputs = [ pep8 nose ];
> +  buildInputs = [ pip pep8 pynose ];
>    # Pep8 tests fail...
>    doCheck = false;

```suggestion
```
