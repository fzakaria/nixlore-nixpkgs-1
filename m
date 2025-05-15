From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] signal-desktop-bin(x86_64-linux; aarch64-linux; darwin): 7.52.0 -> 7.55.0
Date: Thu, 15 May 2025 09:25:35 +0000
Message-ID: <403255.rc2090711086@nixpkgs.nixlore.dev>
In-Reply-To: <403255.patch.1ca8ec60b04d@nixpkgs.nixlore.dev>
References: <403255@nixpkgs.nixlore.dev> <403255.patch.1ca8ec60b04d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403255#discussion_r2090711086
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop-bin/signal-desktop-aarch64.nix b/pkgs/by-name/si/signal-desktop-bin/signal-desktop-aarch64.nix
> @@ -1,7 +1,7 @@
>  { callPackage }:
>  callPackage ./generic.nix { } {
>    pname = "signal-desktop-bin";
> -  version = "7.52.0";
> +  version = "7.54.0-1";

```suggestion
  version = "7.54.0";
```
based on the previous version I think we want this instead
