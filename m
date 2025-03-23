From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] python3Packages.internetarchive: 5.0.0 -> 5.2.1
Date: Sun, 23 Mar 2025 20:28:54 +0000
Message-ID: <381839.c2746408020@nixpkgs.nixlore.dev>
In-Reply-To: <381839@nixpkgs.nixlore.dev>
References: <381839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381839#issuecomment-2746408020
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please do the following when manually backporting changes:
- cherry-pick with `-x`, which will put the commit reference in the new commit message and allow the "check cherry-picks" job to work.

This is also documented: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#manually-backporting-changes

(would also be good to rebase to trigger CI once more)
