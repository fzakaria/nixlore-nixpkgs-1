From: "DragonHunter274" <DragonHunter274@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Hetzner Cloud image builder
Date: Wed, 21 Jan 2026 17:30:27 +0000
Message-ID: <375551.rc2713618426@nixpkgs.nixlore.dev>
In-Reply-To: <375551.patch.7e91237dc848@nixpkgs.nixlore.dev>
References: <375551@nixpkgs.nixlore.dev> <375551.patch.7e91237dc848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375551#discussion_r2713618426
X-GitHub-Login: DragonHunter274
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hc/hcloud-upload-image/package.nix b/pkgs/by-name/hc/hcloud-upload-image/package.nix
> @@ -0,0 +1,34 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  buildGoModule,
> +}:
> +
> +let
> +  version = "0.3.1";

```suggestion
  version = "1.3.0";
```
Can you update hcloud-upload-image to the latest? 
0.3.1 defaults to server types that no longer exist and is therefore nonfunctional, at least for x86 images

https://docs.hetzner.cloud/changelog#2025-10-16-server-types-deprecated
