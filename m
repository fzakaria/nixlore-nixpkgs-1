From: "Spatenheinz" <Spatenheinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-build fails with `infinite recursion` on _module.args used as conditional in submodule.
Date: Thu, 06 Feb 2025 16:04:52 +0000
Message-ID: <379855.c2640257285@nixpkgs.nixlore.dev>
In-Reply-To: <379855@nixpkgs.nixlore.dev>
References: <379855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379855#issuecomment-2640257285
X-GitHub-Login: Spatenheinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should I be using specialArgs:
https://github.com/NixOS/nixpkgs/blob/fbba7b1d9daaaf72a9e572f24b1987c6730386cb/nixos/lib/eval-config-minimal.nix#L18-L22 ??

In any case the infinite recursion is very misleading.
