From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flarectl: init at 0.80.0
Date: Mon, 27 Nov 2023 15:56:01 +0000
Message-ID: <264090.r1750785379@nixpkgs.nixlore.dev>
In-Reply-To: <264090@nixpkgs.nixlore.dev>
References: <264090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264090#pullrequestreview-1750785379
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

If you're unsure regarding the `meta.platforms` checkbox, try `nix eval -f . '${PACKAGE}.meta.platforms'`, or use `nix repl .` ;)

---
Result of `nixpkgs-review pr 264090` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- flarectl

Runs fine, LGTM. Thanks!

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
