From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: add toolchains and llvm
Date: Thu, 17 Apr 2025 16:15:18 +0000
Message-ID: <398741.c2813463356@nixpkgs.nixlore.dev>
In-Reply-To: <398741@nixpkgs.nixlore.dev>
References: <398741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398741#issuecomment-2813463356
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the current state is pretty good, I'd like to get a section explaining how to apply new patches and overriding things but I think it's not a blocker. With overriding, I'm expecting to work on refactoring `pkgs/development/compilers/llvm/common/default.nix` which introduces breaking changes so I think it should be documented after.
