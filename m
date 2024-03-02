From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: build with-apps local
Date: Sat, 02 Mar 2024 21:38:37 +0000
Message-ID: <292825.r1912745366@nixpkgs.nixlore.dev>
In-Reply-To: <292825@nixpkgs.nixlore.dev>
References: <292825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292825#pullrequestreview-1912745366
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

What I don't like about this change is that it implies `allowSubstitutes = false;` which means that i can't just substitute a full system from my private Hydra. However, this is by far not the only instance of that issue and I don't want to punish every single user of remote builds (I'd expect more of them in comparison to people who build their systems with Hydra), so I'll merge this and try to find a solution for the mess with `allowSubstitutes`.
