From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustic: rename from rustic-rs
Date: Mon, 05 Aug 2024 08:06:41 +0000
Message-ID: <331757.c2268434471@nixpkgs.nixlore.dev>
In-Reply-To: <331757@nixpkgs.nixlore.dev>
References: <331757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331757#issuecomment-2268434471
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's not allowed (per CI) to rename a package without moving to the by-name hierarchy, so I'm not sure I agree that these are two different things.

It should be fine to:

1. rename the attribute in one commit
2. move it to `pkgs/by-name` in the second

If this does indeed not work proof this by a screenshot showing that borgi still complaints about this and re-request a review by matthias.
