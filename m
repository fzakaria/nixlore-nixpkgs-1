From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovim: take into account plugin dependencies
Date: Fri, 14 Jun 2024 21:37:23 +0000
Message-ID: <319325.c2168795157@nixpkgs.nixlore.dev>
In-Reply-To: <319325@nixpkgs.nixlore.dev>
References: <319325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319325#issuecomment-2168795157
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this would happen for everyone who had pinned their version of the nightly overlay and then update their nixpkgs for everything else, causing their wrapNeovim function to update but be pulling the old version of lua that the flake pulled, which would cause the build to fail

This isn't a problem, because nixpkgs doesn't need to be backwards compatible with older versions of itself.
