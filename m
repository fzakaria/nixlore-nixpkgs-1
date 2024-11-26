From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.securetar: 2024.2.1 -> 2024.11.0
Date: Tue, 26 Nov 2024 13:28:18 +0000
Message-ID: <359253.rc1858544477@nixpkgs.nixlore.dev>
In-Reply-To: <359253.patch.a7f17f6ee443@nixpkgs.nixlore.dev>
References: <359253@nixpkgs.nixlore.dev> <359253.patch.a7f17f6ee443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359253#discussion_r1858544477
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/securetar/default.nix b/pkgs/development/python-modules/securetar/default.nix
> @@ -19,7 +19,7 @@ buildPythonPackage rec {
>      owner = "pvizeli";
>      repo = "securetar";
>      rev = "refs/tags/${version}";
> -    hash = "sha256-D50ceRlK+v5Uo3qBBpVtKwI8zKU/qh1Njn3qeKM4LiY=";
> +    hash = "sha256-h0GubDuwINDNfDxBVJv74yu/OnzMasq5f0lPoIrNNCA=";
>    };
>  
>    nativeBuildInputs = [ setuptools ];

```suggestion
  build-system = [ setuptools ];
```
