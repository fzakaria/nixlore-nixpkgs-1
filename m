From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] {alttpr-opentracker,am2rlauncher,avalonia-ilspy,clr-loader,dafny,formula,ilspycmd,inklecate,knossosnet}: update from .NET 6/7 to .NET 8
Date: Wed, 18 Dec 2024 10:03:11 +0000
Message-ID: <366067.rc1889961383@nixpkgs.nixlore.dev>
In-Reply-To: <366067.patch.ea961ad641d1@nixpkgs.nixlore.dev>
References: <366067@nixpkgs.nixlore.dev> <366067.patch.ea961ad641d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366067#discussion_r1889961383
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alttpr-opentracker/package.nix b/pkgs/by-name/al/alttpr-opentracker/package.nix
> @@ -15,25 +15,30 @@
> [...]
>    pname = "opentracker";
>    version = "1.8.5";
>  
>    src = fetchFromGitHub {
>      owner = "trippsc2";
> -    repo = pname;
> -    rev = "refs/tags/${version}";
> +    repo = finalAttrs.pname;

```diff
-    repo = finalAttrs.pname;
+    repo = "opentracker";
```
