From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomuks-web: init at 0.4.0-unstable-2025-04-22
Date: Sat, 26 Apr 2025 02:13:39 +0000
Message-ID: <401856.rc2061115781@nixpkgs.nixlore.dev>
In-Reply-To: <401856.patch.c757cf785a50@nixpkgs.nixlore.dev>
References: <401856@nixpkgs.nixlore.dev> <401856.patch.c757cf785a50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401856#discussion_r2061115781
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gomuks-web/package.nix b/pkgs/by-name/go/gomuks-web/package.nix
> @@ -0,0 +1,73 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  buildGo123Module,

```suggestion
  buildGoModule,
```

We can unpin go, since upstream pins 1.24.1 as the toolchain.
