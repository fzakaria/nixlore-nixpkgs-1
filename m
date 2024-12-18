From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] {alttpr-opentracker,am2rlauncher,avalonia-ilspy,clr-loader,dafny,formula,ilspycmd,inklecate,knossosnet}: update from .NET 6/7 to .NET 8
Date: Wed, 18 Dec 2024 10:42:46 +0000
Message-ID: <366067.rc1890018213@nixpkgs.nixlore.dev>
In-Reply-To: <366067.patch.4d1c3d85347c@nixpkgs.nixlore.dev>
References: <366067@nixpkgs.nixlore.dev> <366067.patch.4d1c3d85347c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366067#discussion_r1890018213
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dafny/package.nix b/pkgs/by-name/da/dafny/package.nix
> @@ -1,10 +1,11 @@
> [...]
> +  fetchFromGitHub,
> +  writeScript,
> +  jdk11,
> +  z3,
> +  dotnetCorePackages,
>  }:
>  
>  buildDotnetModule rec {

```diff
-buildDotnetModule rec {
+buildDotnetModule (finalAttrs: {
```
