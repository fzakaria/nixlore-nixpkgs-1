From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] python312Packages.pkginfo: 1.11.1 -> 1.12.0
Date: Wed, 01 Jan 2025 19:42:48 +0000
Message-ID: <366944.c2567124179@nixpkgs.nixlore.dev>
In-Reply-To: <366944@nixpkgs.nixlore.dev>
References: <366944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366944#issuecomment-2567124179
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't find any blockers for linux, either. So at least x86_64-linux and x86_64-darwin should be good to go.

I wonder whether this should target `staging-24.11` instead, given the number of rebuilds? @vcunat
