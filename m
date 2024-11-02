From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Development shell with a pinned nixfmt
Date: Sat, 02 Nov 2024 23:05:34 +0000
Message-ID: <322512.c2453219835@nixpkgs.nixlore.dev>
In-Reply-To: <322512@nixpkgs.nixlore.dev>
References: <322512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322512#issuecomment-2453219835
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix#11699 does fix five reported issues, so it would be unfortunate to regress those now.
While I'm open to refining the new rules for `nix-shell`/`shell.nix`, they would almost certainly make the final logic more complicated and harder to understand, but probably only fix half of this `nix-shell -A` issue.

For these reasons I think it is preferable to fix it completely on the Nixpkgs side
- https://github.com/NixOS/nixpkgs/pull/353240
