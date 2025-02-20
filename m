From: "s-and-witch" <s-and-witch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.haskell.compiler.*: unable to install any compiler that is newer than ghc948
Date: Thu, 20 Feb 2025 11:06:51 +0000
Message-ID: <382735.c2671176723@nixpkgs.nixlore.dev>
In-Reply-To: <382735@nixpkgs.nixlore.dev>
References: <382735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382735#issuecomment-2671176723
X-GitHub-Login: s-and-witch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, yes, as I mentioned in the description, 
- I'm building fully static binaries of an open source project using `pkgsStatic`. 
- I have to maintain building via 9.4 because that's the only version of GHC that works from `pkgsStatic`. 
- I want to build static binaries using other compiler versions, e.g. 9.6.

I would be contented by any way to build fully static haskell binary that works with multiple compiler versions.
