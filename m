From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] m4rie: 20200125 -> 20250103
Date: Sat, 11 Jan 2025 14:05:10 +0000
Message-ID: <370480.c2585279741@nixpkgs.nixlore.dev>
In-Reply-To: <370480@nixpkgs.nixlore.dev>
References: <370480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370480#issuecomment-2585279741
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can manually remove `@SIMD_FLAGS@` from the relevant places (`Makefile.am`, `m4ri.pc.in`, `m4ri/m4ri_config.h.in`) in m4ri. Is that too conservative?
