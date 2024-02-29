From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.textnets: 0.9.3 -> 0.9.4
Date: Thu, 29 Feb 2024 09:14:43 +0000
Message-ID: <291938.rc1507252501@nixpkgs.nixlore.dev>
In-Reply-To: <291938.patch.cd6e28ab9d31@nixpkgs.nixlore.dev>
References: <291938@nixpkgs.nixlore.dev> <291938.patch.cd6e28ab9d31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291938#discussion_r1507252501
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textnets/default.nix b/pkgs/development/python-modules/textnets/default.nix
> @@ -21,22 +22,26 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-fx2S43IqpSMsfJow26jB/D27dyUFQ1PlXP1rbUIZPPQ=";
> +    hash = "sha256-4154ytzo1QpwhKA1BkVMss9fNIkysnClW/yfSVlX33M=";
>    };
>  
> +  # TODO Remove dependency relaxation with version >= 0.9.5

```suggestion
```
not so important tbh
