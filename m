From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] nixVersions.nix_2_24: 2.24.10 -> 2.24.11
Date: Sun, 22 Dec 2024 11:53:23 +0000
Message-ID: <365335.c2558429476@nixpkgs.nixlore.dev>
In-Reply-To: <365335@nixpkgs.nixlore.dev>
References: <365335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365335#issuecomment-2558429476
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> build failure for `nixStatic`

This is currently failing on release-24.11, too, so not a regression.

I can't build on aarch64-darwin, it complains about a missing builder for aarch64-linux (?). Odd.

Does this need more testing or shall we merge it?
