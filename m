From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.IOTty: Fix RiscV cross-compilation
Date: Fri, 20 Jun 2025 07:29:17 +0000
Message-ID: <411195.c2990117500@nixpkgs.nixlore.dev>
In-Reply-To: <411195@nixpkgs.nixlore.dev>
References: <411195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411195#issuecomment-2990117500
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me that build is still failing.
```
       > xconfig.h:114:3: error: invalid preprocessing directive #HAS_FDOPENDIR
       >   114 | # HAS_FDOPENDIR         /**/
       >       |   ^~~~~~~~~~~~~
```
