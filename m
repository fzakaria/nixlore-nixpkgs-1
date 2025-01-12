From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-24.11] treewide: migrate fetchgit rev = "refs/tags/..." to tag
Date: Sun, 12 Jan 2025 20:15:21 +0000
Message-ID: <373256.c2585901450@nixpkgs.nixlore.dev>
In-Reply-To: <373256@nixpkgs.nixlore.dev>
References: <373256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373256#issuecomment-2585901450
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we stop backporting massive treewide changes? I am not looking forward to all the merge conflicts this will create on my stable fork that I then have to fix.

Also as previously demonstrated this caused a bunch of regressions and I am pretty sure that others will happen on stable and for someone not super deep into nixpkgs they are not easily fixable.
