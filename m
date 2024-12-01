From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] gerrit: 3.10.2 -> 3.10.3
Date: Sun, 01 Dec 2024 19:33:02 +0000
Message-ID: <360562.r2471489292@nixpkgs.nixlore.dev>
In-Reply-To: <360562@nixpkgs.nixlore.dev>
References: <360562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360562#pullrequestreview-2471489292
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I we don't backport such a point-release... then it doesn't make sense to maintain a stable channel at all. You could just remain on a specific commit if you didn't want **any** changes. The point of stable is to get bugfixes and non-breaking improvements.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
