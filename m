From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fortran tight-binding ecosystem: enable static/dynamic builds depending on hostPlatform
Date: Fri, 12 Jan 2024 09:42:58 +0000
Message-ID: <280045.c1888758229@nixpkgs.nixlore.dev>
In-Reply-To: <280045@nixpkgs.nixlore.dev>
References: <280045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280045#issuecomment-1888758229
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately not:
```
Broken paths found in a .pc file! /nix/store/7x4n3mawqzv9jrc41dql4mf9ax7l2bsq-tblite-0.3.0-dev/lib/pkgconfig/tblite.pc
The following lines have issues (specifically '//' in paths).
2:libdir=${prefix}//nix/store/328ws9xcli0hyn76074h699yfchz26gq-tblite-0.3.0/lib
```
