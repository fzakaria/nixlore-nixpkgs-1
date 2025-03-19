From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: fix and improve some `src`s
Date: Wed, 19 Mar 2025 13:58:16 +0000
Message-ID: <391262.c2736748757@nixpkgs.nixlore.dev>
In-Reply-To: <391262@nixpkgs.nixlore.dev>
References: <391262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391262#issuecomment-2736748757
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just replacing the attribute, not its value, and only where it makes sense. And this is in the scope of "improving some `src`" since the attribute `sha256` is part of the `src`s.

e.g.: in `pkgs/by-name/m1/m17n_db/package.nix`
