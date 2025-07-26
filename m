From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckdb: 1.2.2 -> 1.3.2
Date: Sat, 26 Jul 2025 18:41:15 +0000
Message-ID: <409698.c3122307389@nixpkgs.nixlore.dev>
In-Reply-To: <409698@nixpkgs.nixlore.dev>
References: <409698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409698#issuecomment-3122307389
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI, this seems to have broken `python3Packages.duckdb`: https://hydra.nixos.org/eval/1817019?filter=duckdb (broke at the same eval as the version got bumped)

@vcunat thanks for flagging that. It looks one last requested change didn't get in. Fix is in #428654.
