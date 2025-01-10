From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 6.3.1.5673 -> 6.2.11.5069 (x86_64-linux only)
Date: Fri, 10 Jan 2025 17:57:14 +0000
Message-ID: <372511.c2583384623@nixpkgs.nixlore.dev>
In-Reply-To: <372511@nixpkgs.nixlore.dev>
References: <372511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372511#issuecomment-2583384623
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @philiptaron I could not figure out how to rewrite the commit, so I did another one. Hope that works. Or happy to do whatever else works best.

I fixed it up. The incantation is `git commit --amend` then `git push --force-with-lease`.
