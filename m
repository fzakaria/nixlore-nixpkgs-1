From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging-next] xar: cannot build on x86_64-linux
Date: Wed, 30 Oct 2024 20:26:29 +0000
Message-ID: <352453.c2448304118@nixpkgs.nixlore.dev>
In-Reply-To: <352453@nixpkgs.nixlore.dev>
References: <352453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352453#issuecomment-2448304118
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @tie ported it to Linux in #329721. I guess they added more use of macOS APIs in the version bump. I’ll see if I can take a look.
> 
> Out of curiosity, what do you use that depends on this on Linux?

I'm actually currently working on getting cross compilation working from `x86_64-linux` (and maybe more) to `x86_64-darwin` at the moment actually. I was inspired by https://github.com/tpoechtrager/osxcross to attempt such a thing, after seeing a proof-of-concept + real results in large-scale software.

Currently all this work is happening out-of-tree on a local repository. I ran into this issue trying to use the [darwin rework #346043](https://github.com/NixOS/nixpkgs/pull/346043) to attempt a minimal build of the SDKs (not building through Nix), and since I could readily use it before, I figured it was a regression worth bringing up.
