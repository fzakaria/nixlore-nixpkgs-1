From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.git: 2.30pre20250624_448cfb71 -> 2.31pre20250712_b1245123
Date: Sat, 12 Jul 2025 14:26:33 +0000
Message-ID: <424593.c3065570822@nixpkgs.nixlore.dev>
In-Reply-To: <424593@nixpkgs.nixlore.dev>
References: <424593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424593#issuecomment-3065570822
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Backport bot having issues?

Uh, that's a quite rare coincidence.. it seems like when you merge exactly at the same time that the label job adds the rebuild labels... the labels event cancels the other backport job, but is then cancelled itself, because it doesn't contain a backport label in that event. Everybody cancelling each other - and the result is that @xokdvium magically opens the backport at the same time :D

Edit: Will fix, ofc.
