From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Fri, 20 Sep 2024 07:13:14 +0000
Message-ID: <342749.rc1768104099@nixpkgs.nixlore.dev>
In-Reply-To: <342749.patch.47928916be70@nixpkgs.nixlore.dev>
References: <342749@nixpkgs.nixlore.dev> <342749.patch.47928916be70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342749#discussion_r1768104099
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-hash/default.nix b/pkgs/development/python-modules/eth-hash/default.nix
> @@ -1,41 +1,50 @@
> [...]
>      owner = "ethereum";
>      repo = "eth-hash";
>      rev = "v${version}";
> -    hash = "sha256-6UN+kvLjjAtkmLgUaovjZC/6n3FZtXCwyXZH7ijQObU=";
> +    hash = "sha256-tFKq+WN8Z1BIAOIfaRtVt4+pnZ99FwHO8/pycmQx5Gg=";
>    };
>  
> +  nativeBuildInputs = [ setuptools ];

```suggestion
  build-system = [ setuptools ];
```
