From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.accelerate: Bump version 1.0.0 -> 1.1.0 and fix few things
Date: Sat, 02 Nov 2024 18:04:52 +0000
Message-ID: <353184.rc1826611830@nixpkgs.nixlore.dev>
In-Reply-To: <353184.patch.f28e7aaed04b@nixpkgs.nixlore.dev>
References: <353184@nixpkgs.nixlore.dev> <353184.patch.f28e7aaed04b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353184#discussion_r1826611830
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/accelerate/default.nix b/pkgs/development/python-modules/accelerate/default.nix
> @@ -113,6 +115,31 @@ buildPythonPackage rec {
>        "test_init_trackers"
>        "test_log"
>        "test_log_with_tensor"
> +
> +      # After enabling MPS in pytorch, these tests started failing

If they only fail on Darwin, they should only be disabled there.
