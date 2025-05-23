From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "lib.meta.availableOn: Return false if pkg parameter is null"
Date: Fri, 23 May 2025 15:03:34 +0000
Message-ID: <410179.r2864752485@nixpkgs.nixlore.dev>
In-Reply-To: <410179@nixpkgs.nixlore.dev>
References: <410179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410179#pullrequestreview-2864752485
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

While I'm in favor of this change for backwards compatibility concerns, I think that using `null` as a shorthand for system-provided package seems iffy and some dummy `system-provided` derivation would be a better solution in the long run. When writing `nix` code, my mental model is that `buildInputs` is a list of derivations, not a list of optional derivations.

Reviewed-by: marcin-serwin <marcin-serwin@users.noreply.github.com>
