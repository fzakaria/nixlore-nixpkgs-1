From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [24.11] libblake3: 1.5.5 -> 1.7.0
Date: Sun, 23 Mar 2025 19:56:32 +0000
Message-ID: <391418.c2746391055@nixpkgs.nixlore.dev>
In-Reply-To: <391418@nixpkgs.nixlore.dev>
References: <391418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391418#issuecomment-2746391055
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please do the following when manually backporting changes:
- mention in the PR description which other PR you are backporting
- cherry-pick with `-x`, which will put the commit reference in the new commit message and allow the "check cherry-picks" job to work.

This is also documented: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#manually-backporting-changes
