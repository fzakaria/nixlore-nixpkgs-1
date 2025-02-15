From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresql: 13.18 -> 13.20, 14.15 -> 14.17, 15.10 -> 15.12, 16.6 -> 16.8, 17.2 -> 17.4
Date: Sat, 15 Feb 2025 11:23:24 +0000
Message-ID: <382282.c2660877761@nixpkgs.nixlore.dev>
In-Reply-To: <382282@nixpkgs.nixlore.dev>
References: <382282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382282#issuecomment-2660877761
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Added a commit for the `postgresqlTestHook` issue, then we can try it out right here.

From the `libpq` commit, I remember there were at least a few cases, where `postgresqlTestHook` **and** `postgresql` were added to the derivation. Those cases would not be caught by this change alone, but let's see how many rebuilds we get with this already :)
