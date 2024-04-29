From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] llvmPackages*.llvm: Disable checkPhase on powerpc64-linux
Date: Mon, 29 Apr 2024 18:32:22 +0000
Message-ID: <296666.r2029287192@nixpkgs.nixlore.dev>
In-Reply-To: <296666@nixpkgs.nixlore.dev>
References: <296666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296666#pullrequestreview-2029287192
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Why is this using `pkgs/development/compilers/llvm/*/llvm/default.nix` instead of the common LLVM nix file? Also, you'll want to target staging.
