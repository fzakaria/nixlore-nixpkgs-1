From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: package with buildNpmPackage
Date: Mon, 15 Jul 2024 18:12:08 +0000
Message-ID: <302759.r2177401462@nixpkgs.nixlore.dev>
In-Reply-To: <302759@nixpkgs.nixlore.dev>
References: <302759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302759#pullrequestreview-2177401462
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* I built this successfully on `aarch64-darwin`, with a disabled sandbox - but that's already been needed before that PR on darwin.
* Some smaller style-related comments regarding update.sh. I also think that the update script could maybe be moved to `pkgs/development/web/playwright`, as it's mostly affecting the driver.nix file there?
* I think the bundling solution works well, Thanks :)
* As this PR is more up-to-date now, I'll re-base & update https://github.com/NixOS/nixpkgs/pull/298944 once this one got merged.

Reviewed-by: phaer <phaer@users.noreply.github.com>
