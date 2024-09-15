From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Playwright: browser improvements, update
Date: Sun, 15 Sep 2024 19:01:34 +0000
Message-ID: <298944.c2351747676@nixpkgs.nixlore.dev>
In-Reply-To: <298944@nixpkgs.nixlore.dev>
References: <298944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298944#issuecomment-2351747676
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Test "Render Nix Manual in firefox" failed with error: "command `test_playwright firefox $NIX_MANUAL_DOCROOT` failed (exit code 1)"

Hm..I hadn't seen firefox failing in local testing, only chromium.

Chromium seems to work now, due to adding `--disable-gpu` to the wrapper. This would ideally be optional? Not sure yet what the best pattern for something like this would be.
