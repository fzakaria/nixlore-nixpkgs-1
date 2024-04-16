From: "guyonvarch" <guyonvarch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edir: 2.27 -> 2.28
Date: Tue, 16 Apr 2024 07:14:00 +0000
Message-ID: <304391.r2002791267@nixpkgs.nixlore.dev>
In-Reply-To: <304391@nixpkgs.nixlore.dev>
References: <304391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304391#pullrequestreview-2002791267
X-GitHub-Login: guyonvarch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look OK:

Add gtrash as example trash program
https://github.com/bulletmark/edir/commit/ddbbb1c8b3f83462c42a82cdd2804fafb1bf58c8

Avoid error on unresolved links 
https://github.com/bulletmark/edir/commit/032cca409dc1e595055fe08fc28fab75244ec75d

Symlinks should not be deleted as directories
https://github.com/bulletmark/edir/commit/41b8716e1f3823a840c596daaf7d73b9a50003bb

I built `edir` on this branch with `nix build edir -f .`, and verified that `Symlinks should not be deleted as directories` works as expected.

Reviewed-by: guyonvarch <guyonvarch@users.noreply.github.com>
