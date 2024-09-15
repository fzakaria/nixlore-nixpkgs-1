From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abctl: init at 0.13.1
Date: Sun, 15 Sep 2024 21:46:15 +0000
Message-ID: <337569.r2305620132@nixpkgs.nixlore.dev>
In-Reply-To: <337569@nixpkgs.nixlore.dev>
References: <337569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337569#pullrequestreview-2305620132
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

runs fine

please either (1) fix the darwin build, (2) set `meta.platforms = lib.platforms.linux;` or (3) set `meta.broken = stdenv.isDarwin;`

Please also reorder the commits so the maintainer-list.nix addition comes first
