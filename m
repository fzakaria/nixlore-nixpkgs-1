From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newlib: Apply patch to fix targeting MIPS
Date: Wed, 14 May 2025 19:26:40 +0000
Message-ID: <407132.c2881321212@nixpkgs.nixlore.dev>
In-Reply-To: <407132@nixpkgs.nixlore.dev>
References: <407132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407132#issuecomment-2881321212
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @nadiaholmquist. I don't have any further use-case for `mips64-embedded`. If you do, maybe you could try building something with this and check that the resulting newlib works fine at runtime?
