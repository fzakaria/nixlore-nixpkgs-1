From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_20: 20.1.0-rc3 -> 20.1.1
Date: Wed, 05 Mar 2025 05:03:25 +0000
Message-ID: <387155.c2699848842@nixpkgs.nixlore.dev>
In-Reply-To: <387155@nixpkgs.nixlore.dev>
References: <387155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387155#issuecomment-2699848842
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> alternatively could fix `llvm/test/lit.cfg.py` if we think we could upstream it.

I think the patch likely would get rejected since Apple uses `arm64` and I don't see anyone else using `aarch64` instead on Apple's platforms.
