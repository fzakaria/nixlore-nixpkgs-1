From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubeswitch: fix broken package; add nixos module
Date: Thu, 11 Apr 2024 23:23:56 +0000
Message-ID: <288162.c2050708701@nixpkgs.nixlore.dev>
In-Reply-To: <288162@nixpkgs.nixlore.dev>
References: <288162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288162#issuecomment-2050708701
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for all the help, @superherointj

Welcome to nixpkgs!

> May I ask what the next step is? After CI, who is gonna merge?

The wait is for CI. Then, I can manually merge it.

> Is it gonna end up in unstable

It will reach `master` first (no cache). Then, `nixos-unstable-small` (partial cache). Then, `nixos-unstable` (cached).

You can track here: https://nixpk.gs/pr-tracker.html?pr=288162

> or can it make it to the next stable release?

Next release, yes.
