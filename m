From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] contour: 0.4.3.6442 -> 0.5.1.7247
Date: Tue, 05 Nov 2024 12:31:11 +0000
Message-ID: <353255.rc1829272743@nixpkgs.nixlore.dev>
In-Reply-To: <353255.patch.b1fa370d51ae@nixpkgs.nixlore.dev>
References: <353255@nixpkgs.nixlore.dev> <353255.patch.b1fa370d51ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353255#discussion_r1829272743
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glaze/package.nix b/pkgs/by-name/gl/glaze/package.nix
> @@ -0,0 +1,29 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake,
> +  avx2 ? false,

```suggestion
  enableAvx2 ? false,
```
