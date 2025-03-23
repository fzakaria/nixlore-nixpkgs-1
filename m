From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [Backport release-24.11] ceph: 19.2.0 -> 19.2.1
Date: Sun, 23 Mar 2025 20:17:12 +0000
Message-ID: <388087.c2746398837@nixpkgs.nixlore.dev>
In-Reply-To: <388087@nixpkgs.nixlore.dev>
References: <388087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388087#issuecomment-2746398837
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since I pulled a lot of stuff over from _master_ one could review just the diff to that:

The proper way to do it, is to cherry-pick each commit from master with `-x`. Then the "check cherry-picks" job will confirm that the picks are the same as on master.

This is also documented: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#manually-backporting-changes

Makes it a lot easier to review.

(needs a rebase anyway, to trigger eval once more)
