From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xmobar: mutually recursive outputs with znver3 cpu microarch enabled and llvm backend
Date: Tue, 23 Sep 2025 12:41:53 +0000
Message-ID: <414362.c3323852943@nixpkgs.nixlore.dev>
In-Reply-To: <414362@nixpkgs.nixlore.dev>
References: <414362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414362#issuecomment-3323852943
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like GHC's LLVM backend does not support the wherefrom primop. I have reported this upstream here: https://gitlab.haskell.org/ghc/ghc/-/issues/26435
