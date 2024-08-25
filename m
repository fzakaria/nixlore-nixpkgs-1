From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openshot-qt fails to generate video
Date: Sun, 25 Aug 2024 21:12:43 +0000
Message-ID: <333472.c2308995454@nixpkgs.nixlore.dev>
In-Reply-To: <333472@nixpkgs.nixlore.dev>
References: <333472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333472#issuecomment-2308995454
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package was bumped to v3.2.1 in nixpkgs two weeks ago in https://github.com/NixOS/nixpkgs/commit/b37576faa4efddb7a8e4394cb14821140bb6d1b2, which should solve the issue according to upstream, but it still fails on my end.

Test using `nix run github:nixos/nixpkgs/b37576faa4efddb7a8e4394cb14821140bb6d1b2#openshot-qt`
