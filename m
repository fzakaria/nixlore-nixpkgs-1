From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: refactor rev = version to tag = version
Date: Fri, 04 Jul 2025 23:59:07 +0000
Message-ID: <422472.c3037449134@nixpkgs.nixlore.dev>
In-Reply-To: <422472@nixpkgs.nixlore.dev>
References: <422472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422472#issuecomment-3037449134
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This and #422131 are going to need a bit more. I currently cannot verify that this or the other change are correct. In general, changes to FODs have the potential of breaking things because the hash is used to cache the output.

Now, if there's a script you've got that changes each of these one at a time, and then makes sure the fetch works the same (think a Nix build command that uses --check, see https://nix.dev/manual/nix/2.25/advanced-topics/diff-hook) then it would be much easier for folks to verify. 🙂
