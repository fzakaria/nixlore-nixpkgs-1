From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] hareHook: init
Date: Wed, 10 Apr 2024 04:56:10 +0000
Message-ID: <295155.rc1558842063@nixpkgs.nixlore.dev>
In-Reply-To: <295155.patch.f1eabff06ec3@nixpkgs.nixlore.dev>
References: <295155@nixpkgs.nixlore.dev> <295155.patch.f1eabff06ec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295155#discussion_r1558842063
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/haredo/package.nix b/pkgs/by-name/ha/haredo/package.nix
> @@ -26,22 +26,19 @@ stdenv.mkDerivation (finalAttrs: {
>      scdoc
>    ];
>  
> +  env.PREFIX = builtins.placeholder "out";
> +

```suggestion
```
`nix build .#haredo` gives the same result for me both with and without env.PREFIX set: safe to remove?
