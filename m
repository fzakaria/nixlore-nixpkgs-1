From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci: add keep-sorted workflow; format and sort top-level/python-packages.nix
Date: Sat, 29 Mar 2025 09:40:42 +0000
Message-ID: <391087.c2763257821@nixpkgs.nixlore.dev>
In-Reply-To: <391087@nixpkgs.nixlore.dev>
References: <391087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391087#issuecomment-2763257821
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, now that we have three workflows that install stuff via pinned nixpkgs, we often get 429 rate limited on the tarball for that nixpkgs revision.

https://github.com/NixOS/nixpkgs/actions/runs/14143005549/job/39626911331?pr=341767
