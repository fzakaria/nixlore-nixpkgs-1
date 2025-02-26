From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loco: 0.2.9 -> 0.14.0
Date: Wed, 26 Feb 2025 17:03:14 +0000
Message-ID: <384851.c2685670093@nixpkgs.nixlore.dev>
In-Reply-To: <384851@nixpkgs.nixlore.dev>
References: <384851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384851#issuecomment-2685670093
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Side note, maybe we should give it git as a runtime dependency? https://github.com/loco-rs/loco/blob/abe016e0c348dfb1099e83ea8bda088fa2965e68/loco-cli/src/git.rs#L168-L173

I doesn't seem too important considering it seems to handle itself fine without it either. It also seems to suggest enabling gix org git2: https://github.com/loco-rs/loco/blob/abe016e0c348dfb1099e83ea8bda088fa2965e68/loco-cli/src/git.rs#L143, so I guess that's an option too. Just thought I'd throw it out there.
