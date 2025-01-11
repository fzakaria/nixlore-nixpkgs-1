From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate fetchgit `rev = "refs/tags/..."` to `tag`
Date: Sat, 11 Jan 2025 15:34:46 +0000
Message-ID: <368177.c2585304785@nixpkgs.nixlore.dev>
In-Reply-To: <368177@nixpkgs.nixlore.dev>
References: <368177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368177#issuecomment-2585304785
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke a bunch of packages, that were quietly fixed, so I'm not super confident that a backport will be including all those fixes.
