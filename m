From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop(aarch64-linux): 7.36.0 -> 7.46.0-1 from COPR
Date: Wed, 05 Mar 2025 13:06:55 +0000
Message-ID: <384032.rc1981363105@nixpkgs.nixlore.dev>
In-Reply-To: <384032.patch.bc560856f159@nixpkgs.nixlore.dev>
References: <384032@nixpkgs.nixlore.dev> <384032.patch.bc560856f159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384032#discussion_r1981363105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/signal-desktop-aarch64.nix b/pkgs/by-name/si/signal-desktop/signal-desktop-aarch64.nix
> @@ -1,8 +1,16 @@
>  { callPackage }:
>  callPackage ./generic.nix { } rec {
>    pname = "signal-desktop";
> +  version = "7.43.0-1";

```suggestion
  version = "7.43.0";
```
or is that ever bigger than 1?
