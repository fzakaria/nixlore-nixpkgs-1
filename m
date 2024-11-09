From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytubefix: test failures
Date: Sat, 09 Nov 2024 03:57:40 +0000
Message-ID: <354126.c2466030896@nixpkgs.nixlore.dev>
In-Reply-To: <354126@nixpkgs.nixlore.dev>
References: <354126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354126#issuecomment-2466030896
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> more failures

Yeah no. Those aren't "more" failures in a technical sense.
The commit which introduced the new version with the failing test suite (feeaf70c4d207045565b7c375086cdf5ee25c0ca) was literally reverted (327821b9c0cf465e60a5277223a92c5579b90f69) in #354094.

Suffice to say I am *not* happy about me fixing things being side-stepped by someone merging their own **66 commit PR** without review as far as I can tell (in the non-breaking changes only ZHF phase of the NixOS release cycle no less), which means that I will henceforth abandon this PR.
If anyone wants to pick it up, do me a favour and put me in a *Co-authored-by*, or even better upgrade to ≥[v8.3.2](https://github.com/JuanBindez/pytubefix/releases/tag/v8.3.2) which already has the fix merged anyways.
