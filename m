From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zarf: add shell completion
Date: Mon, 22 Jul 2024 20:17:47 +0000
Message-ID: <328975.r2192478659@nixpkgs.nixlore.dev>
In-Reply-To: <328975@nixpkgs.nixlore.dev>
References: <328975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328975#pullrequestreview-2192478659
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested build with `nix build .#zarf` and `nix build .#pkgsCross.aarch64-multiplatform.zarf` from `x86_64-linux`.

Note that you could avoid the intermediate `zarf.$shell` file, following the "named fd" method described in https://nixos.org/manual/nixpkgs/unstable/#installshellfiles , but I'll leave that to the package maintainer to decide.

Reviewed-by: SFrijters <SFrijters@users.noreply.github.com>
