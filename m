From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.11] knot-dns: 3.4.2 -> 3.4.3
Date: Sat, 07 Dec 2024 20:39:33 +0000
Message-ID: <362494.c2525304331@nixpkgs.nixlore.dev>
In-Reply-To: <362494@nixpkgs.nixlore.dev>
References: <362494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362494#issuecomment-2525304331
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do not reproduce these errors on an aarch64-darwin. Maybe it's about sandboxing? 

Very likely, yeah.

> Did those tests even work for you on the previous version(s)?

No, they fail on release-24.11 (3.4.2) the same way. Not a blocker.
