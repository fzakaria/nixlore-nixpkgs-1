From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linien-gui: fix build
Date: Tue, 22 Apr 2025 22:56:04 +0000
Message-ID: <400799.rc2054997101@nixpkgs.nixlore.dev>
In-Reply-To: <400799.patch.e3984ab16d75@nixpkgs.nixlore.dev>
References: <400799@nixpkgs.nixlore.dev> <400799.patch.e3984ab16d75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400799#discussion_r2054997101
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
> @@ -84,10 +84,22 @@ let
>        })
>      ];
>  
> +    # A NOTE regarding the Numpy version relaxing: Both Numpy versions 1.x &
> +    # 2.x are supported. However upstream wants to always build with Numpy 2,
> +    # and with it to still be able to run with a Numpy 1 or 2. We insist to
> +    # perform this substitution even though python3.pkgs.numpy is of version 2
> +    # nowadays, because our ecosystem unforetunatly doesn't allow easily

```suggestion
    # nowadays, because our ecosystem unfortunately doesn't allow easily
```
