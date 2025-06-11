From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayUtilities: init
Date: Wed, 11 Jun 2025 17:09:35 +0000
Message-ID: <385960.c2963579545@nixpkgs.nixlore.dev>
In-Reply-To: <385960@nixpkgs.nixlore.dev>
References: <385960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385960#issuecomment-2963579545
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force-pushed changes:

- `getMapKeys` is now `getSortedMapKeys` and includes a note about why it should be use (to avoid non-determinism)
- fixed "argument" typos
- more consistent use of "indexed array" and "associative array" in comments and strings, but keeping "array" and "map" in function names
