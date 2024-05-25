From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libideviceactivation: init at 1.1.1
Date: Sat, 25 May 2024 18:04:13 +0000
Message-ID: <314590.rc1614793491@nixpkgs.nixlore.dev>
In-Reply-To: <314590.patch.fce0a3529351@nixpkgs.nixlore.dev>
References: <314590@nixpkgs.nixlore.dev> <314590.patch.fce0a3529351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314590#discussion_r1614793491
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libideviceactivation/package.nix b/pkgs/by-name/li/libideviceactivation/package.nix
> @@ -0,0 +1,65 @@
> +{
> +  stdenv,
> +  fetchFromGitHub,
> +  lib,
> +  pkg-config,
> +  automake,
> +  autoconf,

```suggestion
  autoreconfHook,
```
