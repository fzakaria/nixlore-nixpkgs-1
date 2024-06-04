From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: remove myself from "code ownership" and 2.3 maintenance
Date: Tue, 04 Jun 2024 06:49:55 +0000
Message-ID: <314065.c2146741385@nixpkgs.nixlore.dev>
In-Reply-To: <314065@nixpkgs.nixlore.dev>
References: <314065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314065#issuecomment-2146741385
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius  you listed your procedure for quality assurance here https://github.com/NixOS/nixpkgs/pull/315262#issuecomment-2139592225

> - Build over all supported systems
> - Build static binaries and test them
> -  Cross compile to classical supported systems
> -  Run i686, misc tests & all installer tests using that specific Nix
> -  Run library eval tests (normally, ofborg takes care of this for you, but double check it)
> -  Verify that nixos-enter behave as expected (a catastrophic regression for the stable Nix in general)
> -  Build Hydra with that Nix and verify it works out of the box
> -  Verify that the new Nix's fetchers work with things like npins, with some interesting cases, e.g. private forges, allRefs = true;, etc.
> -  Evaluate ALL of nixpkgs with nix-eval-jobs which tests two things: nix-eval-jobs compat and Nixpkgs evaluation ~correctness

I suppose you don't roll all of that by hand. Is there code to make all of that run with one command?
