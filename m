From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskell.compiler.ghc{8107,902,92*,94*} on *-darwin
Date: Mon, 23 Dec 2024 21:22:38 +0000
Message-ID: <367686.c2560311319@nixpkgs.nixlore.dev>
In-Reply-To: <367686@nixpkgs.nixlore.dev>
References: <367686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367686#issuecomment-2560311319
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured, too, but I have not been able to figure out why GHC >= 9.6 succeeds. It does not look like they've actually reordered anything upstream from diffing the obvious `rts` source files between 9.4.8 to 9.6.6.
