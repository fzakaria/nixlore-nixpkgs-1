From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/{pr,push}: init
Date: Sat, 14 Jun 2025 14:55:52 +0000
Message-ID: <415006.c2972813379@nixpkgs.nixlore.dev>
In-Reply-To: <415006@nixpkgs.nixlore.dev>
References: <415006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415006#issuecomment-2972813379
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased. The remaining pieces in here are now ready for review.

Note: Many Eval jobs will fail for the `pull_request` event. That's expected, because they try to fetch artifacts from the "PR" workflow, which didn't run on the target branch, yet.

nixpkgs-review 3.4.0 has been released with support for the "PR" workflow and has hit nixpkgs-unstable. Before merging this, we should wait for it to be in the pinned nixpkgs used for the dev shell and for it to be available in all channels:
- Needs to be merged: #416707 :heavy_check_mark: 
- Needs to hit nixos-24.11: https://nixpk.gs/pr-tracker.html?pr=416490 :heavy_check_mark: 
- Needs to hit nixos-25.05: https://nixpk.gs/pr-tracker.html?pr=416491 :heavy_check_mark: 
- Needs to hit nixos-unstable: https://nixpk.gs/pr-tracker.html?pr=416457  :heavy_check_mark:
