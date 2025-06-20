From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencl-caps-viewer: init at 1.20
Date: Fri, 20 Jun 2025 05:05:13 +0000
Message-ID: <418314.rc2158055482@nixpkgs.nixlore.dev>
In-Reply-To: <418314.patch.3045fea7110e@nixpkgs.nixlore.dev>
References: <418314@nixpkgs.nixlore.dev> <418314.patch.3045fea7110e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418314#discussion_r2158055482
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencl-caps-viewer/package.nix b/pkgs/by-name/op/opencl-caps-viewer/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  ocl-icd,
> +  opencl-headers,
> +  libsForQt5,
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
Prefer finalAttrs-style lambdas over rec attrs whenever possible
