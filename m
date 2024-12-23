From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskell.compiler.ghc{8107,902,92*,94*} on *-darwin
Date: Mon, 23 Dec 2024 20:47:23 +0000
Message-ID: <367686.c2560279292@nixpkgs.nixlore.dev>
In-Reply-To: <367686@nixpkgs.nixlore.dev>
References: <367686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367686#issuecomment-2560279292
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`.cfi_startproc` needs to come after the label not before. we have a number of fixes for this in other packages: eg https://github.com/NixOS/nixpkgs/pull/354734/files tho IIRC fix for ghc is not as simple.
