From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Rename murmur package and module to mumble-server
Date: Fri, 27 Jun 2025 22:38:16 +0000
Message-ID: <417105.c3014509634@nixpkgs.nixlore.dev>
In-Reply-To: <417105@nixpkgs.nixlore.dev>
References: <417105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417105#issuecomment-3014509634
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You may have missed renaming `nixos/modules/services/networking/murmur.nix`.

Will work on that on the weekend.

> What kind of rationale do you use when to provide a nixpkgs release notes contribution for a change to the packaging? I know of [the maintainers.md readme](https://github.com/NixOS/nixpkgs/blob/9c0f60491db3f1d26d44a47e15d61709b9c4d051/maintainers/README.md?plain=1#L2) but didn't find it a good guideline.

I will just add a note to 25.11 that `murmur` got deprecated and will be removed in 26.05. I've added an alias pointing to mumble-server for compatibility.
