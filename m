From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgit2: introduce libgit2_1_8 attribute and init at 1.8.1; cargo-generate: 0.21.1 -> 0.21.3
Date: Tue, 13 Aug 2024 10:59:00 +0000
Message-ID: <333660.c2285965368@nixpkgs.nixlore.dev>
In-Reply-To: <333660@nixpkgs.nixlore.dev>
References: <333660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333660#issuecomment-2285965368
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, there are still regressions (e.g. `guile-git` broke `guix`), but probably different ones, so it’s mostly just a job for perusing https://malob.github.io/nix-review-tools-reports/ and coordinating on Matrix.
