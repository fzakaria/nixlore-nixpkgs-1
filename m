From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legcord: add `autoPatchElfHook` for venmic module
Date: Tue, 18 Mar 2025 01:04:59 +0000
Message-ID: <388827.c2731312220@nixpkgs.nixlore.dev>
In-Reply-To: <388827@nixpkgs.nixlore.dev>
References: <388827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388827#issuecomment-2731312220
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I mean `autoPatchelfHook` is not preferable, what about creating a separate drv for venmic then copying it to there, it would remove the need for `autoPatchelfHook` right?
> 
> True, but the binaries for the `venmic` executables are already in there, so it can save effort for now.
> 
> I'll look into making a `venmic` drv tonight, but taking a cursory look, making a build with Nix is kind of cursed already, since when building, cmake-js tries to fetch stuff with the network by default.

Hmm, is there an offline flag of some kind?
