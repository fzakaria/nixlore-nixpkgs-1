From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages: fix pip build on python that does not ship with tomllib
Date: Sun, 05 May 2024 16:56:25 +0000
Message-ID: <309124.c2094876247@nixpkgs.nixlore.dev>
In-Reply-To: <309124@nixpkgs.nixlore.dev>
References: <309124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309124#issuecomment-2094876247
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there some way the fix for this issue can go in sooner than a merge to staging? It's breaking all poetry2nix builds that use python < 3.11
