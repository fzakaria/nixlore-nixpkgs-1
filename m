From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pywlroots: 0.16.6 -> 0.16.7
Date: Thu, 18 Apr 2024 06:46:08 +0000
Message-ID: <304844.r2007991215@nixpkgs.nixlore.dev>
In-Reply-To: <304844@nixpkgs.nixlore.dev>
References: <304844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304844#pullrequestreview-2007991215
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The PR description mentions one of the `passthru.tests` not succeeding, but `qtile` (the only test) still builds and runs without issue for me (on x86_64-linux).

Result of `nixpkgs-review pr 304844` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built:

- python311Packages.pywlroots
- python311Packages.pywlroots.dist
- python311Packages.qtile
- python311Packages.qtile-extras
- python311Packages.qtile-extras.dist
- python311Packages.qtile.dist
- python312Packages.pywlroots
- python312Packages.pywlroots.dist
- qtile

Reviewed-by: chvp <chvp@users.noreply.github.com>
