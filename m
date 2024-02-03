From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xremap: init at 0.8.14
Date: Sat, 03 Feb 2024 20:29:20 +0000
Message-ID: <283278.rc1477123112@nixpkgs.nixlore.dev>
In-Reply-To: <283278.patch.93c0e9cd511e@nixpkgs.nixlore.dev>
References: <283278@nixpkgs.nixlore.dev> <283278.patch.93c0e9cd511e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283278#discussion_r1477123112
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xremap/package.nix b/pkgs/by-name/xr/xremap/package.nix
> @@ -0,0 +1,38 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +, pkg-config
> +, stdenv
> +, wayland

```suggestion
, wayland

, kdeSupport ? true
```
