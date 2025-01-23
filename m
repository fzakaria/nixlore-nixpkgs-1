From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages should be more easily overridable
Date: Thu, 23 Jan 2025 17:36:48 +0000
Message-ID: <375431.c2610535685@nixpkgs.nixlore.dev>
In-Reply-To: <375431@nixpkgs.nixlore.dev>
References: <375431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375431#issuecomment-2610535685
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, also to add what I mentioned on Matrix. I'm thinking of staging LLVM similarly to how we do it for the stdenv bootstrap. This will likely be the bulk of the work but I would like to work on after some of the other PR's I have are done. The reason being is merge conflicts. However, I am able to start some of the pre-work. The first thing being, moving patches from `pkgs/development/compilers/llvm/common/default.nix` to each package's `default.nix`. This is to make the packages more "standalone" from the LLVM common `default.nix`.
