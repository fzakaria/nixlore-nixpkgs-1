From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: make `archive.dir.tar` reproducible
Date: Sat, 01 Mar 2025 22:08:37 +0000
Message-ID: <384987.c2692442787@nixpkgs.nixlore.dev>
In-Reply-To: <384987@nixpkgs.nixlore.dev>
References: <384987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384987#issuecomment-2692442787
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR causes a lot of rebuilds, so it should target the staging branch instead. Please follow the instructions in the contributing guide to rebase: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging.

Yup, I'm [well-aware](github.com/nixos/nixpkgs/commit/1c73a0773caa843fe16ff6e31eb2fcf7c7362695) of staging, but the job that adds the rebuild stats is still sometimes so slow that by the time they're added I've moved on to other things ;) - thanks for pointing it out, updated the target branch.
