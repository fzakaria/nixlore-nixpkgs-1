From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-show-asm: 0.2.30 -> 0.2.31
Date: Sun, 07 Apr 2024 21:59:24 +0000
Message-ID: <302413.r1985259352@nixpkgs.nixlore.dev>
In-Reply-To: <302413@nixpkgs.nixlore.dev>
References: <302413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302413#pullrequestreview-1985259352
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works for me. Note that this release includes https://github.com/pacak/cargo-show-asm/pull/249 which makes it compatible with release-23.11. We can do a backport replacing #288298.

---

Result of `nixpkgs-review pr 302413` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- cargo-show-asm

Reviewed-by: oxalica <oxalica@users.noreply.github.com>
