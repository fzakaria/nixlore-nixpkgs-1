From: "sanderhollaar" <sanderhollaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] servo: update hash
Date: Sat, 01 Mar 2025 18:03:48 +0000
Message-ID: <386145.c2692346199@nixpkgs.nixlore.dev>
In-Reply-To: <386145@nixpkgs.nixlore.dev>
References: <386145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386145#issuecomment-2692346199
X-GitHub-Login: sanderhollaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wow, I'm now seeing `sha256-pvH01rNQrR0cX8NXQHjwL0w9IDK+cMFkd5OKthaOV3c=` for the source hash.
> 
> I think something about the git source is being normalized on various file systems.

With `rev = "5fa014d389f4d47c76f5a82e6c06b73338b1a4ff";` ?

I had `hash mismatch in fixed-output derivation` for servo since early Feb 24, tracking `nixpkgs-unstable`, but this builds servo for me.
