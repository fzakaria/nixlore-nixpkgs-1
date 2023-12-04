From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: diagram explaining what it means for a dependency to be propagated
Date: Mon, 04 Dec 2023 22:06:41 +0000
Message-ID: <271797.rc1414563989@nixpkgs.nixlore.dev>
In-Reply-To: <271797.r1763529869@nixpkgs.nixlore.dev>
References: <271797@nixpkgs.nixlore.dev> <271797.r1763529869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271797#discussion_r1414563989
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/propagation.svg b/doc/stdenv/propagation.svg

Could you change the names to realistic ones?
If we get a compiler or another "tool" involved, I believe that might be a good example, because I would think that `nativeBuildInputs` must cancel the propagation of, say, libraries that built the tool, because those may be of a different platform than what we're building in the current derivation. I can't easily confirm this with the docs, so please check. (Not much of a cross user myself, but I believe this rule would make sense anyway)
