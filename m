From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: remove lib.mdDoc
Date: Tue, 16 Apr 2024 14:43:38 +0000
Message-ID: <303841.c2059268349@nixpkgs.nixlore.dev>
In-Reply-To: <303841@nixpkgs.nixlore.dev>
References: <303841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303841#issuecomment-2059268349
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If this broke nix-darwin, then they need to remove their usage of `lib.mdDoc`, that should be all.

We try to have a friendly deprecation cycle in `lib` so that this kind of thing is at most a warning that can be ignored by users and acted on by maintainers.
Unfortunately, this PR was merged hastily, understandably.
Solution in
- https://github.com/NixOS/nixpkgs/pull/304277
