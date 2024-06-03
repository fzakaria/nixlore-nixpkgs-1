From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgs.pkgsMusl.ghc for static linking
Date: Mon, 03 Jun 2024 09:43:05 +0000
Message-ID: <316850.c2144751312@nixpkgs.nixlore.dev>
In-Reply-To: <316850@nixpkgs.nixlore.dev>
References: <316850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316850#issuecomment-2144751312
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of #208959. Seems like a hadrian bug that got fixed in GHC 9.8. I'll not actively pursue a fix for this. May be there's a patch that could be backported, but I'd recommend using GHC 9.4 or 9.8 if you have to.
