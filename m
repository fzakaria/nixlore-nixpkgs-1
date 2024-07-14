From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] simutrans: 121.0 -> 124.3.1; adopt, refactor
Date: Sun, 14 Jul 2024 03:06:02 +0000
Message-ID: <308395.c2227178475@nixpkgs.nixlore.dev>
In-Reply-To: <308395@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395#issuecomment-2227178475
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing, it would be nice if we could use `fetchpatch` to get those patches instead of putting them into nixpkgs. Not a requirement and I saw that you needed to adjust some tings. Maybe just a thing you could look into if you haven't already.
