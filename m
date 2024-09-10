From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam-run: make free and create version without steam
Date: Tue, 10 Sep 2024 10:55:20 +0000
Message-ID: <334773.c2340335652@nixpkgs.nixlore.dev>
In-Reply-To: <334773@nixpkgs.nixlore.dev>
References: <334773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334773#issuecomment-2340335652
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My understanding is, `steam-run` is used widely for running programs in fhsenv, that isn't necessarily related to steam, and is written into many guides and scattered advice. So we want to have a `steam-run` without `steam`, right?
> 
> I guess we should pick a more accurate name for it, such as `fhsenv-run`.

I think this is more a documentation issue. `nix-ld` is probably a much better solution for most people than `steam-run`
