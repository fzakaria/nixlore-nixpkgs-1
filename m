From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] python312Packages.pkginfo: 1.11.1 -> 1.12.0
Date: Thu, 26 Dec 2024 11:50:39 +0000
Message-ID: <366944.c2562550543@nixpkgs.nixlore.dev>
In-Reply-To: <366944@nixpkgs.nixlore.dev>
References: <366944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366944#issuecomment-2562550543
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I tried to build some of the failing packages manually on this branch and they all succeeded. Those test failures might just happen because of running multiple builds in parallel with nixpkgs-review.

So while there is a lot of noise in the build results, we should confirm that none of those is a real failure caused by the update.
