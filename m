From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nix: 2.18 -> 2.24
Date: Sun, 25 Aug 2024 14:37:14 +0000
Message-ID: <335342.c2308877187@nixpkgs.nixlore.dev>
In-Reply-To: <335342@nixpkgs.nixlore.dev>
References: <335342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335342#issuecomment-2308877187
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `.4` is rather insignificant. It only really fixes a niche crash in `nix shell` shebangs; the evaluator "fix" is redundant, because a different and sufficient fix has already been merged for some time. Good to have, but nothing to lose sleep over.

Fair enough; perhaps https://x.com/DeterminateSys/status/1826952319394513076 was overstating the problem…
