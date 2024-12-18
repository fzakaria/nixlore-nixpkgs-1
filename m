From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] {alttpr-opentracker,am2rlauncher,avalonia-ilspy,clr-loader,dafny,formula,ilspycmd,inklecate,knossosnet}: update from .NET 6/7 to .NET 8
Date: Wed, 18 Dec 2024 11:01:43 +0000
Message-ID: <366067.rc1890045646@nixpkgs.nixlore.dev>
In-Reply-To: <366067.r2511366638@nixpkgs.nixlore.dev>
References: <366067@nixpkgs.nixlore.dev> <366067.r2511366638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366067#discussion_r1890045646
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-gei/package.nix b/pkgs/by-name/gh/gh-gei/package.nix
> @@ -6,16 +6,16 @@
> [...]
>  buildDotnetModule rec {
>    pname = "gh-gei";
> -  version = "1.9.0";
> +  version = "1.11.0";
>  
>    src = fetchFromGitHub {
>      owner = "github";
>      repo = pname;

```diff
-    repo = pname;
+    repo = "gh-gei";
```
