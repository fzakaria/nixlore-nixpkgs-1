From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openbsd.{sys,stand}: Pin clang18 & make useful running out of a nix store
Date: Thu, 03 Sep 2026 14:48:02 +0000
Message-ID: <371695.c5527530903@nixpkgs.nixlore.dev>
In-Reply-To: <371695@nixpkgs.nixlore.dev>
References: <371695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371695#issuecomment-5527530903
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey! sorry for resurrecting an old thread, but this seems to have the most context: can we now unpin clang 18? we're working on removing llvm 18 from nixpkgs, and `openbsd.sys` is one of the few remaining dependents. i'd try to do it myself but i don't have an openbsd machine to work with :)
