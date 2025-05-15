From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Thu, 15 May 2025 23:22:17 +0000
Message-ID: <406531.rc2092092174@nixpkgs.nixlore.dev>
In-Reply-To: <406531.rc2092013964@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev> <406531.rc2092013964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#discussion_r2092092174
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/lib/default.nix b/pkgs/development/cuda-modules/lib/default.nix
> @@ -0,0 +1,13 @@
> +let
> +  lib = import ../../../../lib;
> +in
> +lib.fixedPoints.makeExtensible (final: {

I'm afraid I don't understand with respect to "auto-called args" and the snippet you have with `import` -- are you talking about `callPackage`?
