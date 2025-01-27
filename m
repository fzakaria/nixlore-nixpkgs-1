From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types.nix: allow CA paths in `pathInStore`
Date: Mon, 27 Jan 2025 11:13:01 +0000
Message-ID: <377007.r2574416430@nixpkgs.nixlore.dev>
In-Reply-To: <377007@nixpkgs.nixlore.dev>
References: <377007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377007#pullrequestreview-2574416430
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The general approach looks good to me.

IMO we should also consider changing this in Nix, as this placeholder syntax leaves unnecessary guesswork
- https://github.com/NixOS/nix/issues/12361

Until that might be resolved in Nix, we'll want this for the experimental versions of `ca-derivations`.
