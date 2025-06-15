From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] z3: build with cmake, 4.15.0 -> 4.15.1
Date: Sun, 15 Jun 2025 23:13:33 +0000
Message-ID: <415966.c2974746615@nixpkgs.nixlore.dev>
In-Reply-To: <415966@nixpkgs.nixlore.dev>
References: <415966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415966#issuecomment-2974746615
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the plan upstream is to have the OCaml binding installation fixed in the next release. 🎊

Won't help us for the old versions that fstar depends on (and apparently has no plans to change, because it breaks people's proofs - see https://github.com/FStarLang/FStar/issues/3689), but it's something. IIRC the Python+autotools build system has never changed since I started helping out with maintenance, and mostly only broke due to previous python 3.12 changes that removed some builtins.
