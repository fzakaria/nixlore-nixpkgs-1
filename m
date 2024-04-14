From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}: use common llvm
Date: Sun, 14 Apr 2024 02:07:24 +0000
Message-ID: <303521.c2053853235@nixpkgs.nixlore.dev>
In-Reply-To: <303521@nixpkgs.nixlore.dev>
References: <303521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303521#issuecomment-2053853235
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank No, I tried master but I was getting those spooky `binutils.override` missing errors in `pkgs/stdenv/adapters.nix`. I was suggested to switch to staging and it fixed my issues.
