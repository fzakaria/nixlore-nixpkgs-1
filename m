From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/haskell-packages.nix: llvm 12 -> llvm 15
Date: Tue, 04 Feb 2025 15:15:03 +0000
Message-ID: <379039.c2634278485@nixpkgs.nixlore.dev>
In-Reply-To: <379039@nixpkgs.nixlore.dev>
References: <379039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379039#issuecomment-2634278485
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> shellcheck uses GHC 9.6 which isn't even changed by this PR.

Then why did GHC 9.6 stuff rebuild?

> Also note that LLVM isn't necessarily used on many platforms. Most notable use of the LLVM backend is aarch64 for GHC < 9.2.

I did build and test on aarch64 but didn't see any problems so that's good at least. I'm just not sure what uses GHC < 9.2.
