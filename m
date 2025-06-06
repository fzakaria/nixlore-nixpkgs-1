From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Fri, 06 Jun 2025 00:22:07 +0000
Message-ID: <408414.c2947209524@nixpkgs.nixlore.dev>
In-Reply-To: <408414@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#issuecomment-2947209524
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just double checking - are there further steps needed on this pull request before we can move forward? I'd like to avoid having it sit for so long and not get merged!

Yes sorry - I've had a few things happening in personal life since raising that have blocked further dev. Hoping to get back onto it this week. Let me flag this as draft until that is resolved.

This will also conflict with the work in #391520. Getting tests working and marking grammars as broken where appropriate are both good things IMO. If that's approaching mergable state happy to for it to sequence first, then I can integrate those same changes in what's defined here. Likewise for other grammar updates. I have a script that automates the re-write from the old JSON definitions to what's included in this PR so rework to update is minimal. Please don't let the presence of this block other maintenance and updates.
