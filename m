From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: move switch inhibitors to Rust
Date: Fri, 11 Dec 2026 15:20:02 +0000
Message-ID: <599980.c7625110098@nixpkgs.nixlore.dev>
In-Reply-To: <599980@nixpkgs.nixlore.dev>
References: <599980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599980#issuecomment-7625110098
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, but even then you will still need more custom patches to actually get rid of the activation script. Most likely your systems still have one? Or do you call nixos-init straight from stc somehow?

Yeah, sort of. My `$out/activate` is just a symlink to nixos-init's activate, with a small patch so it handles etc itself. 

I'd assumed moving this stuff into stc was the end goal, but if it's not, then I'm fine with closing this PR.
