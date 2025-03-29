From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale: 1.80.3 -> 1.82.0
Date: Sat, 29 Mar 2025 01:21:28 +0000
Message-ID: <393600.rc2019646523@nixpkgs.nixlore.dev>
In-Reply-To: <393600.patch.da8f1782c18c@nixpkgs.nixlore.dev>
References: <393600@nixpkgs.nixlore.dev> <393600.patch.da8f1782c18c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393600#discussion_r2019646523
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tailscale-gitops-pusher/package.nix b/pkgs/by-name/ta/tailscale-gitops-pusher/package.nix
> @@ -1,10 +1,10 @@
> [...]
>    lib,
>    tailscale,
> -  buildGo123Module,
> +  buildGoModule,
>  }:
>  
> -buildGo123Module {
> +buildGoModule {

Should we stick with
```suggestion
buildGo124Module {
```
if this is known to break?
