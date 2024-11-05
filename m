From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {segger-jlink,nrfconnect,nrf-command-line-tools}: drop
Date: Tue, 05 Nov 2024 20:28:38 +0000
Message-ID: <353880.c2458094383@nixpkgs.nixlore.dev>
In-Reply-To: <353880@nixpkgs.nixlore.dev>
References: <353880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353880#issuecomment-2458094383
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I like NixOS, but this is exactly the sort of thing that pushes me away from it.

I would like to note that NixOS would never prevent you from using this sort of software; it'd be trivial to add a flake or simply pull in a third-party derivation as a tarball. Nixpkgs, on the other hand, should have a bare minimum entry bar for packages, and packages that actively implement security vulnerabilities shouldn't make the cut - the top-level is supposed to be a *curated* package set, after all.

It's also important to remember that every other distribution has a much more restrictive set of rules for acceptable packages. The fact that this existed for so long in Nixpkgs while other distributions would have deleted it is quite alarming.
