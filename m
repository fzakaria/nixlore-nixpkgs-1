From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] nixos/snapper: Add peristentTimer option to config
Date: Sat, 18 May 2024 12:40:01 +0000
Message-ID: <312549.c2118811745@nixpkgs.nixlore.dev>
In-Reply-To: <312549@nixpkgs.nixlore.dev>
References: <312549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312549#issuecomment-2118811745
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your contribution.

Here is some doc for manual backport: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#manually-backporting-changes.  Could you make some changes such as PR title and `git cherry-pick -x` according to that?

> using lib.mdDoc to be consistent with the rest of the options on this branch

This is indeed an disadvantage of [auto backport](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automatically-backporting-changes), which I think is acceptable.  If you want an auto backport, I can help with that.
