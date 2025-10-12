From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zelda64recomp: init at 1.2.2
Date: Sun, 12 Oct 2025 05:43:35 +0000
Message-ID: <313013.c3393956077@nixpkgs.nixlore.dev>
In-Reply-To: <313013@nixpkgs.nixlore.dev>
References: <313013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313013#issuecomment-3393956077
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is there a way to ship a "dummy" baserom for this package? e.g., a ROM that has all the assets in the expected locations, but instead of the original assets they're freely distributable stock assets.

if we could package it this way, then the package would be buildable, and maintainable/reviewable with all the normal tooling (`nixpkgs-review`, etc). users could supply their own rom by overriding (or via something like `zelda64recomp.passthru.z64-with-official-assets` that overrides the baserom via the `requireFile` stuff you have here currently).
