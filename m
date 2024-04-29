From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hackedbox: fix new clang
Date: Mon, 29 Apr 2024 01:55:22 +0000
Message-ID: <307599.rc1582481445@nixpkgs.nixlore.dev>
In-Reply-To: <307599.patch.23185c1deb08@nixpkgs.nixlore.dev>
References: <307599@nixpkgs.nixlore.dev> <307599.patch.23185c1deb08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307599#discussion_r1582481445
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hackedbox/default.nix b/pkgs/applications/window-managers/hackedbox/default.nix
> @@ -32,6 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
>      pkg-config
>    ];
>  
> +  CXXFLAGS = "-std=c++98";

```suggestion
  env.CXXFLAGS = "-std=c++98";
```
