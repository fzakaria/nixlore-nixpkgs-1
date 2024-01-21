From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: disable on powerpc64le
Date: Sun, 21 Jan 2024 16:02:04 +0000
Message-ID: <282591.c1902679843@nixpkgs.nixlore.dev>
In-Reply-To: <282591@nixpkgs.nixlore.dev>
References: <282591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282591#issuecomment-1902679843
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amjoseph-nixpkgs If we abandon this bootstrap path, we should also remove all the powerpc64le special casing from `haskell-packages.nix`, I'd say?
