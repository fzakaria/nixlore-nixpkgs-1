From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-audit: 0.20.0 -> 0.20.1
Date: Sat, 17 Aug 2024 21:43:14 +0000
Message-ID: <335192.r2244154637@nixpkgs.nixlore.dev>
In-Reply-To: <335192@nixpkgs.nixlore.dev>
References: <335192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335192#pullrequestreview-2244154637
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for this !

I found this PR important because without this `cargo-audit` can't compile

1 package built:
cargo-audit

Result of `nixpkgs-review pr 335192` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- cargo-audit

I tested the built binary, it works for me

Reviewed-by: pinage404 <pinage404@users.noreply.github.com>
