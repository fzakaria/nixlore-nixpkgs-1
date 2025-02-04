From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/haskell-packages.nix: llvm 12 -> llvm 15
Date: Tue, 04 Feb 2025 06:13:11 +0000
Message-ID: <379039.c2632972132@nixpkgs.nixlore.dev>
In-Reply-To: <379039@nixpkgs.nixlore.dev>
References: <379039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379039#issuecomment-2632972132
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built `shellcheck` using this PR and that seems to work just fine. This is going to staging so maybe we push into there and if there's too many failures then we just revert? I'm not familiar with Haskell stuff so I'm not entirely sure what or how we should be testing.
