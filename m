From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: use zero for trivialautovarinit
Date: Wed, 26 Mar 2025 20:23:15 +0000
Message-ID: <393344.c2755665735@nixpkgs.nixlore.dev>
In-Reply-To: <393344@nixpkgs.nixlore.dev>
References: <393344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393344#issuecomment-2755665735
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another piece of documentation that would need updating: https://github.com/NixOS/nixpkgs/blob/fa84f121e090ad71a7864c997573237b6a03476c/doc/stdenv/stdenv.chapter.md?plain=1#L1596

Note that we still _have_ LLVM versions back to 12, so we'd presumably need some workaround for them... and quietly switching modes depending on compiler version adds a degree of weirdness.

Do know of any specific cases of this change preventing a crash?
