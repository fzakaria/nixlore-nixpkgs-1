From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-lc: 1.39.0 -> 1.42.0
Date: Mon, 13 Jan 2025 00:50:21 +0000
Message-ID: <369942.r2545573869@nixpkgs.nixlore.dev>
In-Reply-To: <369942@nixpkgs.nixlore.dev>
References: <369942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369942#pullrequestreview-2545573869
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good. I verified that the tests are passing (on aarch64-linux) and that aws-lc's bssl and openssl commands work correctly via `nix build github:r-ryantm/nixpkgs/a8849734322f035fde27e0b52d74736964dcb07a#aws-lc`.

Reviewed-by: theoparis <theoparis@users.noreply.github.com>
