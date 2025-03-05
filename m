From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_20: 20.1.0-rc3 -> 20.1.1
Date: Wed, 05 Mar 2025 05:01:30 +0000
Message-ID: <387155.c2699845886@nixpkgs.nixlore.dev>
In-Reply-To: <387155@nixpkgs.nixlore.dev>
References: <387155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387155#issuecomment-2699845886
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why don't we set the triple to `arm64-apple-darwin`?

not sure if that would break other things in nixpkgs that but could give it a try. perhaps we should also change `common/mlir/default.nix` to match the changes in `llvm` as that also sets `LLVM_XXX_TRIPLE`.

alternatively could fix `llvm/test/lit.cfg.py` if we think we could upstream it.
