From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: proton-ge
Date: Wed, 21 May 2025 20:29:36 +0000
Message-ID: <389657.c2899156058@nixpkgs.nixlore.dev>
In-Reply-To: <389657@nixpkgs.nixlore.dev>
References: <389657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389657#issuecomment-2899156058
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PedroHLC Sadly, wine is missing some tooling for, for instance, VR stuff. Proton has a lot of hacks that are useful, but the fact that it's Steam-only is an issue. FHS build in an isolated nix build environment would still be useful, both to pin its environment consistently, and to allow, e.g., automatic patching against upstream. It is possible to do this with iterated merging, and some custom per-user solution, but that seems inferior.

So I guess the question is, should someone try to start a separate project for this?
