From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mupdf: 1.24.8 -> 1.24.9, fixes
Date: Thu, 19 Sep 2024 00:21:25 +0000
Message-ID: <342894.c2359665592@nixpkgs.nixlore.dev>
In-Reply-To: <342894@nixpkgs.nixlore.dev>
References: <342894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342894#issuecomment-2359665592
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `libclang` error there looks like what I fixed in [6e0421e](https://github.com/NixOS/nixpkgs/commit/6e0421e551ac153e31014b294f6f03939071135a); odd if it’s still happening.

Yes, that made its way into `default.nix` for `mupdf`. Somehow, it still seems to be happening. It's a mystery.

Build log: https://gist.github.com/sarahec/97d280ae7a8e0cdb0f24535f1ef40726
