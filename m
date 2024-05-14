From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python package fixes
Date: Tue, 14 May 2024 13:47:29 +0000
Message-ID: <311156.rc1600076352@nixpkgs.nixlore.dev>
In-Reply-To: <311156.patch.0e17d6807174@nixpkgs.nixlore.dev>
References: <311156@nixpkgs.nixlore.dev> <311156.patch.0e17d6807174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311156#discussion_r1600076352
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cgroup-utils/default.nix b/pkgs/development/python-modules/cgroup-utils/default.nix
> @@ -1,30 +1,34 @@
> [...]
>  
>  buildPythonPackage rec {
>    version = "0.8";
>    format = "setuptools";
>    pname = "cgroup-utils";
>  
> -  buildInputs = [ pep8 nose ];
> +  buildInputs = [ pip pep8 pynose ];

```suggestion
```
I don't think we need these packages in `buildInputs`.
