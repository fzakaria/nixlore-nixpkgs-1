From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pycrdt: 0.10.7 -> 0.10.8
Date: Fri, 06 Dec 2024 17:54:31 +0000
Message-ID: <362488.rc1873786311@nixpkgs.nixlore.dev>
In-Reply-To: <362488.patch.fe76ffc48a47@nixpkgs.nixlore.dev>
References: <362488@nixpkgs.nixlore.dev> <362488.patch.fe76ffc48a47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362488#discussion_r1873786311
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycrdt/default.nix b/pkgs/development/python-modules/pycrdt/default.nix
> @@ -19,14 +19,14 @@
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "jupyter-server";
>      repo = "pycrdt";
> -    rev = "refs/tags/${version}";
> -    hash = "sha256-Yb8ZFfJ/chF6+DUq7kLAxeRH9tuOCD2KiXxFG7ljQwg=";
> +    tag = version;

The tag argument is a nice addition!
