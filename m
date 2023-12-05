From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: diagram explaining what it means for a dependency to be propagated
Date: Tue, 05 Dec 2023 19:23:39 +0000
Message-ID: <271797.rc1416177602@nixpkgs.nixlore.dev>
In-Reply-To: <271797.rc1414563989@nixpkgs.nixlore.dev>
References: <271797@nixpkgs.nixlore.dev> <271797.rc1414563989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271797#discussion_r1416177602
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/propagation.svg b/doc/stdenv/propagation.svg

The text is trying to explain the concept in the domain, not trying to raise questions about implementation details that aren't quite relevant at this early stage of understanding, because I'm pretty sure they've been solved by memoization in `pkgs` attributes and other package sets in there.
