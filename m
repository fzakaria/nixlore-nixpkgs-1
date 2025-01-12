From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] mpris-timer: 1.6.2 -> 2.0.3
Date: Sun, 12 Jan 2025 12:25:33 +0000
Message-ID: <373086.c2585713709@nixpkgs.nixlore.dev>
In-Reply-To: <373086@nixpkgs.nixlore.dev>
References: <373086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373086#issuecomment-2585713709
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you backport with the `-x` option for git cherry-pick, the cherry-pick CI job will pick it up and check that it matches the original commit. This makes it much easier as a reviewer.

This is explained in the contribution guidelines: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#manually-backporting-changes

Though, in this case the changes are easily checked manually, it's only 3 lines.
