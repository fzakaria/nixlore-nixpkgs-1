From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc96{3,4}: fix builds on aarch64-linux
Date: Wed, 02 Apr 2025 12:42:40 +0000
Message-ID: <390688.c2772443708@nixpkgs.nixlore.dev>
In-Reply-To: <390688@nixpkgs.nixlore.dev>
References: <390688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390688#issuecomment-2772443708
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However I am confused by those haskell.nix references. Does haskell.nix use nixpkgs ghcs for bootstraping?

Correct. It will now try to use 9.6.6 if available: https://github.com/input-output-hk/haskell.nix/pull/2342/files
