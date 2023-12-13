From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.path.hasStorePathPrefix`: init
Date: Wed, 13 Dec 2023 23:44:52 +0000
Message-ID: <273883.c1854864191@nixpkgs.nixlore.dev>
In-Reply-To: <273883@nixpkgs.nixlore.dev>
References: <273883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273883#issuecomment-1854864191
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fricklerhandwerk Because this is technically not a store path: `/nix/store/nvl9ic0pj1fpyln3zaqrf4cclbqdfn1j-foo/bar/baz`. I need a function specifically to return whether a path has a store path as a prefix. That is for https://github.com/NixOS/nixpkgs/pull/273884
