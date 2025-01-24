From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bms-to-osu: init at 2.5-unstable-2025-01-14
Date: Fri, 24 Jan 2025 17:59:25 +0000
Message-ID: <366957.rc1929053895@nixpkgs.nixlore.dev>
In-Reply-To: <366957.patch.6d0fcc327556@nixpkgs.nixlore.dev>
References: <366957@nixpkgs.nixlore.dev> <366957.patch.6d0fcc327556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366957#discussion_r1929053895
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bms-to-osu/package.nix b/pkgs/by-name/bm/bms-to-osu/package.nix
> @@ -0,0 +1,45 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  buildDotnetModule,
> +  dotnetCorePackages,
> +  fetchurl,

Nit: unused
```suggestion
```
