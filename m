From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 17 Jun 2025 11:00:30 +0000
Message-ID: <388463.r2934923152@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#pullrequestreview-2934923152
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I wasn't able to review in more detail before, I know it's not fun to deal with multiple rounds of review.

Most of my comments are minor and could be ignored if you have a different opinion. Some are also more questions than feedback.

In particular I'm curious about the pattern of passing all of a particular package's package-args through to the underlying `generic.nix` package; as I don't understand what this is for.
