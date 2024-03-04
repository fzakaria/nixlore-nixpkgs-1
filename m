From: "haraldh" <haraldh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.19.2 pkg-config for protobuf-c
Date: Mon, 04 Mar 2024 10:17:26 +0000
Message-ID: <289979.rc1510924140@nixpkgs.nixlore.dev>
In-Reply-To: <289979.rc1509631992@nixpkgs.nixlore.dev>
References: <289979@nixpkgs.nixlore.dev> <289979.rc1509631992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289979#discussion_r1510924140
X-GitHub-Login: haraldh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/unbound/default.nix b/pkgs/tools/networking/unbound/default.nix
> @@ -58,6 +58,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/NLnetLabs/unbound/commit/59d98b9ef64e597c331c27160715d7a1b40c8638.patch";
> +      hash = "sha256-DvYoYBTXOwbR8Z0GRgt724WqX3dbIEOdICU2/VMRSVQ=";
> +    })
> +    # Fix for previous patch
> +    # https://github.com/NLnetLabs/unbound/issues/1006
> +    (fetchpatch {
> +      url = "https://github.com/NLnetLabs/unbound/commit/93490a0fc1bf9e62e6edcd6b69f1463c7ac410e9.patch";

sorry... done and checked compilation on master branch
