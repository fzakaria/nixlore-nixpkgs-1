From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgit2: introduce libgit2_1_8 attribute and init at 1.8.1; cargo-generate: 0.21.1 -> 0.21.3
Date: Mon, 12 Aug 2024 19:48:52 +0000
Message-ID: <333660.c2284788799@nixpkgs.nixlore.dev>
In-Reply-To: <333660@nixpkgs.nixlore.dev>
References: <333660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333660#issuecomment-2284788799
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My impression was that staging-next was sufficiently far enough along that we shouldn’t cause another ~3k rebuilds and more potential breakage, so it’d have to go to the next cycle. If we think it’s okay to bump `libgit2` in staging-next at this juncture, though, that’d be better, especially since I already spent the cycles to find the likely regressions.
