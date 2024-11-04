From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to deal with license compliance?
Date: Mon, 04 Nov 2024 05:47:15 +0000
Message-ID: <342570.c2453870090@nixpkgs.nixlore.dev>
In-Reply-To: <342570@nixpkgs.nixlore.dev>
References: <342570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342570#issuecomment-2453870090
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

REUSE is for annotating source code upstream for licence and copyright information. REUSE‐annotated code would be a lot easier for us to automate compliance with, but is a rarity in the wild; we can’t rely on it in general, though it may make sense to build our tooling around it as an ideal case and then figure out how to extend it to the common case. The REUSE tool can automate producing an SPDX‐format SBOM document, which may be closer to the kind of thing we’d want to install with packages. There is also CycloneDX; frankly, I have no idea how they compare, and asking Google for comparisons results in a bunch of incomprehensible LLM sludge.
