From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redlib: 0.35.1-unstable-2024-11-01 -> 0.36.0
Date: Sun, 06 Apr 2025 08:30:31 +0000
Message-ID: <393696.c2781306067@nixpkgs.nixlore.dev>
In-Reply-To: <393696@nixpkgs.nixlore.dev>
References: <393696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393696#issuecomment-2781306067
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please do the following when manually backporting changes:
- mention in the PR description which other PR you are backporting (the one you mentioned seems not to be everything)
- cherry-pick with `-x`, which will put the commit reference in the new commit message and allow the "check cherry-picks" job to work.

This is also documented: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#manually-backporting-changes
