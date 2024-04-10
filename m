From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [23.11] python311Packages.notebook: 7.0.6 -> 7.0.8
Date: Wed, 10 Apr 2024 20:18:02 +0000
Message-ID: <303093.c2048367014@nixpkgs.nixlore.dev>
In-Reply-To: <303093@nixpkgs.nixlore.dev>
References: <303093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303093#issuecomment-2048367014
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please backport the 2 commits with `git cherry-pick -x ...` so the commit message contains the original commit hash (that's why the `Check cherry-picks` workflow is unhappy)? 

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#manually-backporting-changes


Also this has been flagged with the Security label and I'm not sure why. The changelog does not seem to mention a security issue https://github.com/jupyter/notebook/blob/v7.0.8/CHANGELOG.md and I cannot find something related to these versions in their [advisories](https://github.com/jupyter/notebook/security). Can you clarify? Thanks!
