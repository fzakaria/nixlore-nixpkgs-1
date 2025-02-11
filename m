From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: fixes for pkgsCross.ucrt64
Date: Tue, 11 Feb 2025 19:54:33 +0000
Message-ID: <357744.c2651923034@nixpkgs.nixlore.dev>
In-Reply-To: <357744@nixpkgs.nixlore.dev>
References: <357744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357744#issuecomment-2651923034
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a bit reluctant to adding a UCRT haskell entry to release-* jobs until executables can actually be built.

Understood, though release-cross.nix is kind of a jobset of failures in some ways…



> Shall we land this as-is after making an upstream issue for the `win32-no-hsc2hs` bit ?

Whatever suits you. I think we could definitely land parts of it, e.g. the split sections stuff.
