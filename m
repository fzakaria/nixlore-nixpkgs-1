From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: 2023.11.6 -> 2023.12.5
Date: Thu, 28 Dec 2023 22:34:04 +0000
Message-ID: <277425.c1871586648@nixpkgs.nixlore.dev>
In-Reply-To: <277425@nixpkgs.nixlore.dev>
References: <277425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277425#issuecomment-1871586648
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead of manually making and committing the changes, use [git cherry-pick -x](https://git-scm.com/docs/git-cherry-pick) for each commit from the pull request you'd like to backport. Either git cherry-pick -x <commit> when the reason for the backport is obvious (such as minor versions, fixes, etc.), otherwise use git cherry-pick -xe <commit> to add a reason for the backport to the commit message. Here is [an example](https://github.com/nixos/nixpkgs/commit/5688c39af5a6c5f3d646343443683da880eaefb8) of this.

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#manually-backporting-changes
