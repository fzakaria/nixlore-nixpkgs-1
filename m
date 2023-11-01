From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/x11: move extraLayouts into xkb attrset
Date: Wed, 01 Nov 2023 19:56:29 +0000
Message-ID: <264787.rc1379271854@nixpkgs.nixlore.dev>
In-Reply-To: <264787.patch.7d7744f15f8f@nixpkgs.nixlore.dev>
References: <264787@nixpkgs.nixlore.dev> <264787.patch.7d7744f15f8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264787#discussion_r1379271854
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -568,7 +568,7 @@ This is how the pull request looks like in this case: [https://github.com/NixOS/
>  To run the main types of tests locally:
>  
>  - Run package-internal tests with `nix-build --attr pkgs.PACKAGE.passthru.tests`
> -- Run [NixOS tests](https://nixos.org/manual/nixos/unstable/#sec-nixos-tests) with `nix-build --attr nixosTest.NAME`, where `NAME` is the name of the test listed in `nixos/tests/all-tests.nix`
> +- Run [NixOS tests](https://nixos.org/manual/nixos/unstable/#sec-nixos-tests) with `nix-build --attr nixosTests.NAME`, where `NAME` is the name of the test listed in `nixos/tests/all-tests.nix`

Good catch!
