From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsbkb: patch time crate for Rust 1.80
Date: Sun, 11 Aug 2024 11:04:37 +0000
Message-ID: <333605.r2231792347@nixpkgs.nixlore.dev>
In-Reply-To: <333605@nixpkgs.nixlore.dev>
References: <333605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333605#pullrequestreview-2231792347
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 333605` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- rsbkb

Thanks!

Targeting `staging-next` is fine, but `master` would also have been fine. If `staging-next` had already merged, we’d have to retarget it on `master`. For something like this I would generally base it on and target `master` but use `nixpkgs-review` to check that it works rebased on top of the `staging-next` cycle with the breaking change.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
