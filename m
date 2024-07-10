From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.pony: fix python3.12 compat, fix flask-mailman, fix flask-security-too
Date: Wed, 10 Jul 2024 21:48:54 +0000
Message-ID: <325181.c2221588751@nixpkgs.nixlore.dev>
In-Reply-To: <325181@nixpkgs.nixlore.dev>
References: <325181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325181#issuecomment-2221588751
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > python = python3Packages.python.withPackages (p: [ p.setuptools ]);
> 
> Cool. But doesn't tribler use a special `libtorrent-rasterbar-1_2_x` version?

Yeah. I can mark it broken if you don't want.
