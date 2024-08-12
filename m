From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPgrxExtension: avoid empty RUSTFLAGS
Date: Mon, 12 Aug 2024 09:41:05 +0000
Message-ID: <333982.c2283518511@nixpkgs.nixlore.dev>
In-Reply-To: <333982@nixpkgs.nixlore.dev>
References: <333982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333982#issuecomment-2283518511
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant I would agree with that, but I don't have a darwin machine to test, so can't know for sure it doesn't break anything.

Also, just changing the `=` to `+=` would require adding a space before (to separate what was there previously, if any), which would result in the same problem this PR is trying to fix (but for darwin this time). It would have to be conditional concatenation, not sure how to do that with bash.
