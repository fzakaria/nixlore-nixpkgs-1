From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: fix sandboxed build on darwin
Date: Tue, 26 Mar 2024 13:28:31 +0000
Message-ID: <262124.rc1539233089@nixpkgs.nixlore.dev>
In-Reply-To: <262124.patch.ce685a84225f@nixpkgs.nixlore.dev>
References: <262124@nixpkgs.nixlore.dev> <262124.patch.ce685a84225f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262124#discussion_r1539233089
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/gyp-patches.nix b/pkgs/development/web/nodejs/gyp-patches.nix
> @@ -0,0 +1,21 @@
> +{ fetchpatch }:
> +let
> +  name = "darwin-sandbox.patch";
> +  url = "https://github.com/nodejs/gyp-next/pull/216.patch";

please use the commit url, since it's more stable:
```suggestion
  url = "https://github.com/nodejs/gyp-next/commit/43509c3d7d805baa2fb393b0420297d34fe398de.patch";
```
Besides that, LGTM
