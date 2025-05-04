From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] LPCNet: drop
Date: Sun, 04 May 2025 17:44:53 +0000
Message-ID: <403914.c2849335027@nixpkgs.nixlore.dev>
In-Reply-To: <403914@nixpkgs.nixlore.dev>
References: <403914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403914#issuecomment-2849335027
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is so weird - @illdefined has contributed `lpcnetfreedv` in #142368 and I'm surprised they missed that LPCNet was already available in Nixpkgs since #316920 ...

I am a bit confused about this as #142368 dates from 2021 but #316920 from 2024. Are you sure you referenced the correct PR?

Considering that this was four years ago, I can’t recall the exact circumstances, but I vaguely remember that there was an LPCNet derivation in nixpkgs, but that it was _not_ the fork by David Rowe required to build FreeDV.

Skimming through the commits, I see a merge commit c89838eb1cecb404f53f2ec2a97458008f519261 dated June 2024 which merges another commit 1a00c7665948b4adcebc0ee24dc1977e25903cc2 dated April 2020. This commit supposedly initialises LPCNet at version 0.5, which was however only released in [May 2023](https://github.com/drowe67/LPCNet/releases/tag/v0.5).

I feel like something is very odd here.
