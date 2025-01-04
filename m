From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.git: 2.25.0pre20241101_2e5759e3 -> 2.26.0pre20250102_deb3533e
Date: Sat, 04 Jan 2025 20:26:27 +0000
Message-ID: <370305.c2571403399@nixpkgs.nixlore.dev>
In-Reply-To: <370305@nixpkgs.nixlore.dev>
References: <370305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370305#issuecomment-2571403399
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I give up.

There are two tests failing: `nix_api_expr_test.nix_build_drv` and `nix_api_expr_test.nix_expr_realise_context`, logs:

```
building '/build/tests_nix-store.ue3K4P/my_nix_store/bkbxcbv30qygsvgyn40wx17sz5prmasn-myname.drv'...
error: executing '/bin/sh': No such file or directory
building '/build/tests_nix-store.0oRhWQ/my_nix_store/jz2psda3x8nrvp76rj48arkqwvrkmwyf-letsbuild.drv'...
error: executing '/bin/sh': No such file or directory
building '/build/tests_nix-store.wVBXua/my_nix_store/6l41ljjkr8bkmfg8fy7jx9wm8dcglpws-letsbuild.drv'...
error: executing '/bin/sh': No such file or directory
```

Also ./result/bin includes tests
