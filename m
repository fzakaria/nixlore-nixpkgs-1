From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Thu, 10 Jul 2025 12:43:35 +0000
Message-ID: <402019.rc2197634376@nixpkgs.nixlore.dev>
In-Reply-To: <402019.patch.b86b6dbe1e73@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.patch.b86b6dbe1e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2197634376
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depthai-core/generic.nix b/pkgs/by-name/de/depthai-core/generic.nix
> @@ -0,0 +1,315 @@
> [...]
> +
> +  rerun_sdk = fetchzip {
> +    url = "https://github.com/rerun-io/rerun/releases/download/0.16.1/rerun_cpp_sdk.zip";
> +    hash = "sha256-tYwcRjlU8m+OHkwdbQeM+X5outF0NFbj8Ee3y5h9+l0=";
> +    stripRoot = false; # Important for zip files to preserve the directory structure
> +  };
> +
> +  #samplesLib = pkgs.callPackage ./samples.nix { };

If this hasn't been deleted, consider adding to passthru.
