From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.4.1
Date: Tue, 02 Sep 2025 17:04:54 +0000
Message-ID: <400941.rc2316682972@nixpkgs.nixlore.dev>
In-Reply-To: <400941.patch.fae41a5ee90b@nixpkgs.nixlore.dev>
References: <400941@nixpkgs.nixlore.dev> <400941.patch.fae41a5ee90b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400941#discussion_r2316682972
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
> @@ -0,0 +1,352 @@
> [...]
> +  # Apple dependencies
> +  cctools,
> +  # Allow to independently override the jdks used to build and run respectively
> +  jdk_headless,
> +  # Toggle for hacks for running bazel under buildBazelPackage:
> +  # Always assume all markers valid (this is needed because we remove markers; they are non-deterministic).
> +  # Also, don't clean up environment variables (so that NIX_ environment variables are passed to compilers).
> +  version ? "8.2.1",

This comment does not seem to relate to the parameter?
