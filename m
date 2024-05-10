From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parallel-full: fix missing files
Date: Fri, 10 May 2024 09:26:20 +0000
Message-ID: <304018.c2104270026@nixpkgs.nixlore.dev>
In-Reply-To: <304018@nixpkgs.nixlore.dev>
References: <304018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304018#issuecomment-2104270026
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One week of radio silence, I'll assume review. I both manually inspected and ran a `diff -r` between the wrapped and unwrapped derivation, only the wrapper and the `sym` symlink are different. LGTM, thanks!

Result of `nixpkgs-review pr 304018` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- parallel-full
- parallel-full.doc
- parallel-full.man
