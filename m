From: "eopb" <eopb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-information: init at 0.4.2
Date: Mon, 01 Apr 2024 18:44:21 +0000
Message-ID: <300703.rc1546707643@nixpkgs.nixlore.dev>
In-Reply-To: <300703.rc1546703852@nixpkgs.nixlore.dev>
References: <300703@nixpkgs.nixlore.dev> <300703.rc1546703852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300703#discussion_r1546707643
X-GitHub-Login: eopb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-information/package.nix b/pkgs/by-name/ca/cargo-information/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "cargo-test-macro-0.1.0" = "sha256-4u3Ium+WYBdyocuehDulRgUOR74JC6AUI2+A5xlnUGw=";
> +    };
> +  };
> +
> +  checkFlags = [
> +    # Some tests require network access which is not available in sandboxed Nix builds.

:+1: that's better, https://github.com/NixOS/nixpkgs/compare/b2f3a820395a928da4bb35326a47eb5ecde55483..62be6e81405cfd2dd47caf7074f297995b20618c
