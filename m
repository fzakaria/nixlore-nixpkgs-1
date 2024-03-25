From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] unstableGitUpdater: Use stableVersion, update to new format, offer hardcoded 0 version
Date: Mon, 25 Mar 2024 12:08:32 +0000
Message-ID: <280501.c2017860346@nixpkgs.nixlore.dev>
In-Reply-To: <280501@nixpkgs.nixlore.dev>
References: <280501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280501#issuecomment-2017860346
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As much as I dislike temporarily breaking updaters by not fixing all uses of `unstableGitUpdater` together with this, you're prolly right… Rebuild counts aside, some of the packages get auto-updated very frequently which causes merge conflicts, and I kinda don't have as much spare time as I'd like to keep this updated every day.

Leaving only the changes to `unstableGitUpdater` here, will submit the treewide changes to everything afterwards.
