From: "fmbearmf" <fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: proton-ge
Date: Mon, 03 Nov 2025 09:22:32 +0000
Message-ID: <389657.c3479599405@nixpkgs.nixlore.dev>
In-Reply-To: <389657@nixpkgs.nixlore.dev>
References: <389657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389657#issuecomment-3479599405
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@PedroHLC](https://github.com/PedroHLC) Sadly, wine is missing some tooling for, for instance, VR stuff. Proton has a lot of hacks that are useful, but the fact that it's Steam-only is an issue. FHS build in an isolated nix build environment would still be useful, both to pin its environment consistently, and to allow, e.g., automatic patching against upstream. It is possible to do this with iterated merging, and some custom per-user solution, but that seems inferior.
> 
> So I guess the question is, should someone try to start a separate project for this?

iirc, Valve has their wine fork (the primary part of Proton) publicly available at https://github.com/ValveSoftware/wine

so you don't need Proton in its entirety, just the Wine build. Proton is the bundle of that Wine fork and other libraries.
