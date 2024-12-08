From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vim (when neovim is broken)
Date: Sun, 08 Dec 2024 17:58:34 +0000
Message-ID: <363307.c2526292446@nixpkgs.nixlore.dev>
In-Reply-To: <363307@nixpkgs.nixlore.dev>
References: <363307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363307#issuecomment-2526292446
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't have to be resolved by fixing `neovim-unwrapped` on `armv7l-linux`. It could just as easily be fixed by improving the layout of `vim-utils.nix` so that it's possible to disable the offending hooks. I already spent a day seeing if this could be done non-invasively, but I couldn't figure out how to do it in an overlay.
