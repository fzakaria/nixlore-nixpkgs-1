From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: File set library tracking issue and feature requests
Date: Thu, 09 Nov 2023 00:01:45 +0000
Message-ID: <266356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266356
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Context

With sponsoring from [Antithesis](https://antithesis.com/) :sparkles:, following the [`lib.path` library](https://github.com/NixOS/nixpkgs/issues/210426), I've been able to work on [`lib.fileset`](https://nixos.org/manual/nixpkgs/unstable/#sec-fileset) in recent months, a new library in Nixpkgs to select local files to use for sources. Originally I opened a [WIP PR](https://github.com/NixOS/nixpkgs/pull/222981) as a proof-of-concept and to get feedback on the general design. Later I also created [a Discourse post](https://discourse.nixos.org/t/easy-source-filtering-with-file-sets/29117) to gather more feedback. After not getting a lot of feedback though (but also nobody complaining), we (me, @roberth and @fricklerhandwerk) were content enough with its general design and therefore agreed to accept my PRs to incrementally build up the library in Nixpkgs.

So over the last months I made a bunch of PRs, and had them reviewed and merged by @roberth and @fricklerhandwerk. Today I'm happy to say that the library is very usable, check out its [reference docs](https://nixos.org/manual/nixpkgs/unstable/#sec-fileset)! It's not perfect, but the basic feature set is there and is [tested thoroughly](https://github.com/NixOS/nixpkgs/blob/master/lib/fileset/tests.sh).

Originally I used the WIP PR to summarise the on-going work, but it would be better to have a dedicated tracking issue for this instead, so I'm creating this issue for that. Furthermore I'm going to use this issue to collect feature requests for the file set library.

## Finished, ongoing and proposed interface changes

- https://github.com/NixOS/nixpkgs/pull/245623
- https://github.com/NixOS/nixpkgs/pull/255025
- https://github.com/NixOS/nixpkgs/pull/256417
- https://github.com/NixOS/nixpkgs/pull/257356
- https://github.com/NixOS/nixpkgs/pull/259065
- https://github.com/NixOS/nixpkgs/pull/260265
- https://github.com/NixOS/nixpkgs/pull/261732
- https://github.com/NixOS/nixpkgs/pull/267091
- https://github.com/NixOS/nixpkgs/pull/267384
- https://github.com/NixOS/nixpkgs/pull/264891
- https://github.com/NixOS/nixpkgs/pull/265964
- https://github.com/NixOS/nixpkgs/pull/266362
- https://github.com/NixOS/nixpkgs/issues/269283
- https://github.com/NixOS/nixpkgs/issues/288592
- https://github.com/NixOS/nixpkgs/issues/267387
  Status: Unsure
- https://github.com/NixOS/nixpkgs/issues/266106
  Status: Unsure
- https://github.com/NixOS/nixpkgs/issues/266366
  Status: Unsure
- https://github.com/NixOS/nixpkgs/issues/268878
  Status: Unsure
- https://github.com/NixOS/nixpkgs/issues/269504
  Status: Unsure
- https://github.com/NixOS/nixpkgs/issues/269517
  Status: Unsure
- https://github.com/NixOS/nixpkgs/issues/271307
  Status: Unsure

Indirectly related:
- https://github.com/NixOS/nixpkgs/issues/264541
  Definitely out of scope for file set library
  Status: Unsure
- https://github.com/NixOS/nix/issues/8820
  This is a proposed addition to the Nix builtins to improve file set library performance.
  Status: Unsure
- https://github.com/NixOS/nix/issues/9292

If you're trying to use the library but run into problems related to any of the above issues, please leave a comment there or :+1: it, especially if its status is unsure. And if you have a request for a new feature, please comment it here, ideally with an issue/PR!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266356
