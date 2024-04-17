From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests.networking: refactor and add NetworkManager support
Date: Wed, 17 Apr 2024 19:32:26 +0000
Message-ID: <292472.c2062068599@nixpkgs.nixlore.dev>
In-Reply-To: <292472@nixpkgs.nixlore.dev>
References: <292472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292472#issuecomment-2062068599
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Diff looks good to me! I see there is an open review comment about end-to-end DNS checks, but that can probably be done later in a follow-up so this PR can go ahead and get merged

yes, there is two open comments about more tests:
- https://github.com/NixOS/nixpkgs/pull/292472#discussion_r1543904457
- https://github.com/NixOS/nixpkgs/pull/292472#discussion_r1543899085

but I want to add them in another pr because I want to get this in before 24.05 branch-of (because of the NM module changes)

> I'll merge it when ofborg is green

thank you <3
you can also build `nix-build -A nixosTests.networking.*` if you want to be 100% sure (afaik ofborg only builds vm tests if a package with passthru.tests get's modified)
