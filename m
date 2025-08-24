From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle: fix permissions of file copied from store
Date: Sun, 24 Aug 2025 01:01:17 +0000
Message-ID: <289575.c3217517191@nixpkgs.nixlore.dev>
In-Reply-To: <289575@nixpkgs.nixlore.dev>
References: <289575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289575#issuecomment-3217517191
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @drupol I am a bit lost here; to what should `meta.platforms` be changed? And why?

`[ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ]`, I'm guessing? So, leaving out the BSDs and other architectures like RISC-V which Isabelle doesn't publish tarballs for.

I can open a rebase of this PR if needed.
