From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] calibre: build it from git source instead of tarball
Date: Mon, 19 Feb 2024 06:53:10 +0000
Message-ID: <289684.c1951810843@nixpkgs.nixlore.dev>
In-Reply-To: <289684@nixpkgs.nixlore.dev>
References: <289684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289684#issuecomment-1951810843
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, I think it burdens the user to mess with user-agents-data instead of using the prebundled one. Moreover, however, I think it burdens NixOS to apply patches to calibre to download a new version of that file "every minute".

It's totally wrong. This file changes every time calibre got bootstrap, the patch fix it.

> For your second point, the bootstrap is NOT highly non-reproducible, since I extensively reworked the upstream build system to make it merely "minimally non-reproducible".

It's still non-reproducible. If you bootstrap calibre twice, the checksum of tarball is different. Do you think it would be better to make bootstrap fully reproducible?
