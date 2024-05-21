From: "mrkline" <mrkline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] nixos/snapper: Add peristentTimer option to config
Date: Tue, 21 May 2024 04:06:15 +0000
Message-ID: <312549.c2121690180@nixpkgs.nixlore.dev>
In-Reply-To: <312549@nixpkgs.nixlore.dev>
References: <312549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312549#issuecomment-2121690180
X-GitHub-Login: mrkline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I ask is that you also reference the backported commit hash

The PR description contains that as well; I assumed that it would be used as the commit message when the PR is merged.

> I suggest an auto-backport

I'm not a maintainer (yet!), so I don't think I have the powers to do so.

I force-pushed a commit generated from `cherry-pick -x`, referencing the previous commit and PR. I hope that addresses your feedback - apologies for any misunderstanding!
