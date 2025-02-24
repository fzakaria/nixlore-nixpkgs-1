From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tectonic: 0.15.0 -> 0.15.0-unstable-2025-02-21
Date: Mon, 24 Feb 2025 06:19:46 +0000
Message-ID: <384610.c2677524747@nixpkgs.nixlore.dev>
In-Reply-To: <384610@nixpkgs.nixlore.dev>
References: <384610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384610#issuecomment-2677524747
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We probably only need to change the added `--web-bundle` flag to `--bundle`. Testing build...

**P.S.** for the `0.15.0` release a possible fix may be to simply use `clangStdenv` for linux, but I have no experience doing this before.

**Update:** nope, upstream changed the cli such that our wrapper no longer works... Now that's tricky. Let me see what we can do...
