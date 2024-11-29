From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: fix passthru tests
Date: Fri, 29 Nov 2024 21:16:37 +0000
Message-ID: <354018.c2508670763@nixpkgs.nixlore.dev>
In-Reply-To: <354018@nixpkgs.nixlore.dev>
References: <354018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354018#issuecomment-2508670763
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> > Build using
> > ```shell
> > $ nix-build -A pkgs.nexusmods-app.passthru.tests
> > ```
> 
> That finishes in less than a second on my machine, with no feedback and exit code 0. Adding `--check` does not change the outcome.

Sorry, I should've been more clear. That's how to run the tests, however the second commit in this PR completely disables all the tests. See https://github.com/NixOS/nixpkgs/pull/354018/files#r1863938537

I intended that command for testing _without_ this PR and/or testing the first commit of this PR.

---

> I've noticed that these tests pass intermittently, at least on my machine.

Interesting... I was unable to get the tests to build at all, and assumed it was due to https://github.com/Nexus-Mods/NexusMods.App/issues/2179 (hence disabling them entirely in the second commit)
