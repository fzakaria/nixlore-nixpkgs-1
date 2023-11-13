From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spglib: enable Fortran support
Date: Mon, 13 Nov 2023 09:39:07 +0000
Message-ID: <267172.c1807785745@nixpkgs.nixlore.dev>
In-Reply-To: <267172@nixpkgs.nixlore.dev>
References: <267172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267172#issuecomment-1807785745
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would not call a 20 MB (or 55%) increase in closure size "marginal". However, the increase in closure size comes from pulling in the the Fortran libraries. Most applications using spglib already need Fortran anyway, so that for example the closure size of cp2k will not grow notably.
