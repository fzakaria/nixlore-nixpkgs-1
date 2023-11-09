From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-10-26
Date: Thu, 09 Nov 2023 17:30:09 +0000
Message-ID: <263535.c1804260299@nixpkgs.nixlore.dev>
In-Reply-To: <263535@nixpkgs.nixlore.dev>
References: <263535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263535#issuecomment-1804260299
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat are there plans to merge this soon?

I think this PR is the "2023-11-06 Wait for staging-next merge into master" from https://github.com/NixOS/nixpkgs/issues/258640 that ZHF was supposed to wait for (but didn't?)

The upgrade of Rust to 1.73 is on this branch, but not on `master`, and it has new warnings which break a bunch of packages... I worry that people haven't noticed that because it hasn't merged back to `master` yet and most people develop against `master` rather than `staging`.  Most of the fixes don't cause mass-rebuilds so they can be done on `master` once this merges back.

If there are specific obstacles preventing this from merging to `master` that I can help with, let me know what they are.
