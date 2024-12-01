From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.importCargoLock: allow duplicated packages with git.
Date: Sun, 01 Dec 2024 11:28:21 +0000
Message-ID: <282798.rc1864858994@nixpkgs.nixlore.dev>
In-Reply-To: <282798.patch.356c02d3c706@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev> <282798.patch.356c02d3c706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798#discussion_r1864858994
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-rev-with-hash/default.nix b/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-rev-with-hash/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "rand-0.8.3-6ecbe2626b2cc6110a25c97b1702b347574febc7" = "0l3p174bpwia61vcvxz5mw65a13ri3wy94z04xrnyy5lzciykz4f";
> +    };
> +  };

Add the test using the name with hash.
