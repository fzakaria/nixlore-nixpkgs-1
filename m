From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cudaPackages: introduce cudaLib and switch from backendStdenv to cudaStdenv
Date: Mon, 12 May 2025 16:20:11 +0000
Message-ID: <405751.rc2085033144@nixpkgs.nixlore.dev>
In-Reply-To: <405751.patch.b0f36d530d18@nixpkgs.nixlore.dev>
References: <405751@nixpkgs.nixlore.dev> <405751.patch.b0f36d530d18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405751#discussion_r2085033144
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/lib/default.nix b/pkgs/development/cuda-modules/lib/default.nix
> @@ -0,0 +1,11 @@
> +{ lib }:

Let's make it static?

```suggestion
let
  lib ? import ../../../../lib;
in
```
