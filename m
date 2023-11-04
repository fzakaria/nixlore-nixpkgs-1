From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc.libgcc: compare host and target platforms, rather than their triples
Date: Sat, 04 Nov 2023 05:58:20 +0000
Message-ID: <264976.c1793354025@nixpkgs.nixlore.dev>
In-Reply-To: <264976@nixpkgs.nixlore.dev>
References: <264976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264976#issuecomment-1793354025
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebuilt the entire `pkgs.tests.cross.sanity` mega-regression-suite at commit a37a7d2f1293ec3845717e388d12b9395b3efbd9.

This won't break anything.  If it does I take full responsibility.
