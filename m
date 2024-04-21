From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] falkon: fix build
Date: Sun, 21 Apr 2024 14:48:09 +0000
Message-ID: <305734.rc1573792773@nixpkgs.nixlore.dev>
In-Reply-To: <305734.patch.ef4d2c116fd8@nixpkgs.nixlore.dev>
References: <305734@nixpkgs.nixlore.dev> <305734.patch.ef4d2c116fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305734#discussion_r1573792773
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/falkon/default.nix b/pkgs/kde/gear/falkon/default.nix
> @@ -9,7 +9,7 @@
>  mkKdeDerivation {
>    pname = "falkon";
>  
> -  extraNativeBuildInputs = [qttools qtwebchannel qtwebengine];
> +  extraNativeBuildInputs = [qttools qtwebchannel qtwebengine python3Packages.python];

```suggestion
  extraNativeBuildInputs = [qttools qtwebchannel qtwebengine python3];
```
