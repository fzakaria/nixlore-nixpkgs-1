From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] postgresql: add new feature options
Date: Sat, 23 Nov 2024 16:00:04 +0000
Message-ID: <358238.r2456427443@nixpkgs.nixlore.dev>
In-Reply-To: <358238@nixpkgs.nixlore.dev>
References: <358238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358238#pullrequestreview-2456427443
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This gives me a different derivation than on the merge-base with master. I'm pretty sure this is because the order of `buildInputs` is different, hence this is a mass-rebuild and will need to target staging[1].

Sure, we could also retain the order, but I think this would make the expression weirder than it needs to be, so I think just waiting is OK.

[1] Kinda sucks that ofborg got even slower so I have to de facto do those checks on my again :roll_eyes:
