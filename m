From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Fri, 12 Dec 2025 06:30:27 +0000
Message-ID: <408414.c3645113444@nixpkgs.nixlore.dev>
In-Reply-To: <408414@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#issuecomment-3645113444
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nekowinston I still need to come back to this and include your suggestions around `updateScript`. This just brings everything up to the latest with what's on main (new grammars, and recent updates included).

For any grammars that don't have a tagged version the [`0-unstable-YYYY-MM-DD` convention](https://github.com/OPNA2608/nixpkgs/blob/master/pkgs/README.md#versioning) is used, with the date being the referenced commit date. The build logs a warning if there's a version declared in the tree-sitter metadata that differs from this. I'm on the fence over using that version here anyway (even if there's not a tag) so open to preferences / thoughts / opinions there.
