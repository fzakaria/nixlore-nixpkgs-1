From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: upgrade to repository2-3
Date: Sun, 16 Feb 2025 06:33:22 +0000
Message-ID: <360151.c2661278400@nixpkgs.nixlore.dev>
In-Reply-To: <360151@nixpkgs.nixlore.dev>
References: <360151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360151#issuecomment-2661278400
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 The last push, [90c8b98](https://github.com/NixOS/nixpkgs/pull/360151/commits/90c8b98330ccd14e39434f9959ac2f38d542094c), fixes the problems while running
```
NIXPKGS_ALLOW_UNFREE=1 nix-build -A androidenv.test-suite
```
on `aarch64-darwin` host, and provides enough warnings for `aarch64-linux` host. Let me know if you have more concerns.

cc: @numinit @RossComputerGuy
