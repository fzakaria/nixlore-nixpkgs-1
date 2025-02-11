From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: brave
Date: Tue, 11 Feb 2025 16:31:57 +0000
Message-ID: <381132.c2651349422@nixpkgs.nixlore.dev>
In-Reply-To: <381132@nixpkgs.nixlore.dev>
References: <381132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381132#issuecomment-2651349422
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually since you're on `1355a0cbfeac61d785b7183c0caaec1f97361b43`, you're probably using the wrong input entirely.
Do not use `branch-off-24.11` as an input, that is a tag that will not get updates ever.

_**If you want stable, use `nixos-24.11` or `nixpkgs-24.11-darwin`, and update your inputs regularly.**_

(Also, it would be helpful in the future if you fill out the issue template correctly, since the issue template claims you're on unstable, not stable.)
