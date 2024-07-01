From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: disable `zerocallusedregs` hardening flag on clang stdenv
Date: Mon, 01 Jul 2024 05:49:16 +0000
Message-ID: <323668.c2199290039@nixpkgs.nixlore.dev>
In-Reply-To: <323668@nixpkgs.nixlore.dev>
References: <323668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323668#issuecomment-2199290039
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, it would be nice if `hardeningDisable = [];` didn't cause a rebuild. `null` also won't work in this case, so: 68538d36ced3.
