From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pypng: ref -> tag, update homepage, 0.20220715.0 -> 0.20231004.0
Date: Mon, 01 Sep 2025 11:40:01 +0000
Message-ID: <399313.rc2313719583@nixpkgs.nixlore.dev>
In-Reply-To: <399313.patch.32b6f6f267c4@nixpkgs.nixlore.dev>
References: <399313@nixpkgs.nixlore.dev> <399313.patch.32b6f6f267c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399313#discussion_r2313719583
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypng/default.nix b/pkgs/development/python-modules/pypng/default.nix
> @@ -8,14 +8,14 @@
> [...]
>      repo = "pypng";
> -    rev = "refs/tags/${pname}-${version}";
> -    hash = "sha256-tTnsGCAmHexDWm/T5xpHpcBaQcBEqMfTFaoOAeC+pDs=";
> +    tag = "${pname}-${version}";
> +    hash = "sha256-xNUI3yGfwmaccCxgljIZzgJ6YgNxcuOzCXDE7RFJP2I=";
>    };
>  
>    nativeBuildInputs = [ setuptools ];

```suggestion
  build-system = [ setuptools ];
```
