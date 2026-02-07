From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mimalloc: portability improvements
Date: Sat, 07 Feb 2026 11:40:29 +0000
Message-ID: <415633.c3864350801@nixpkgs.nixlore.dev>
In-Reply-To: <415633@nixpkgs.nixlore.dev>
References: <415633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415633#issuecomment-3864350801
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first commit is fine, but the second commit still changes way too many things at once without enough explanation. I can't tell from all these changes why they were made. Commits should be atomic units, and I'm sure that there are a bunch of changes mixed together that are actually independent. Can't review that way.
