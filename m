From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/synapse: implement more advanced integration test
Date: Sun, 14 Jun 2026 19:14:05 +0000
Message-ID: <400845.rc3410081550@nixpkgs.nixlore.dev>
In-Reply-To: <400845.patch.fa813ababda0@nixpkgs.nixlore.dev>
References: <400845@nixpkgs.nixlore.dev> <400845.patch.fa813ababda0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400845#discussion_r3410081550
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-federation-tester/package.nix b/pkgs/by-name/ru/rust-federation-tester/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    })
> +    (fetchpatch {
> +      url = "https://github.com/MTRNord/rust-federation-tester/commit/96f933b9d3700f4f8981a0acd4c15731112ff5f8.patch";
> +      hash = "sha256-ZfJ3u+zfBgN41AJbqDirE0DN3EjGLNrHsfpkk8vg7P8=";
> +    })
> +    # part of #28, but rebased against #29
> +    ./socket-activation.patch
> +  ];

All 3 PRs have been merged (thanks!).

Since all 3 have been squash-merges though, either update your `fetchpatch` to point to the commits on `main`, or bump the version to `0.5.0-unstable-2026-05-31`.

Up to you :)
