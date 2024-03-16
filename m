From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protonmail-bridge-gui: init at 3.9.1
Date: Sat, 16 Mar 2024 17:02:15 +0000
Message-ID: <295600.rc1527201637@nixpkgs.nixlore.dev>
In-Reply-To: <295600.patch.df4ffc959dda@nixpkgs.nixlore.dev>
References: <295600@nixpkgs.nixlore.dev> <295600.patch.df4ffc959dda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295600#discussion_r1527201637
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-bridge-gui/package.nix b/pkgs/by-name/pr/protonmail-bridge-gui/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +    grpc
> +    protobuf
> +    zlib
> +    gtest
> +    sentry-native
> +  ];
> +
> +  sourceRoot = "source/internal/frontend/bridge-gui";

I think, but I may be wrong, that you need to use something else.

Something like:

```nix
sourceRoot = "${src.name}/internal/frontend/bridge-gui";
```
