From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] doc: fix pypy39 removal
Date: Sun, 01 Jun 2025 13:48:34 +0000
Message-ID: <412950.c2927254388@nixpkgs.nixlore.dev>
In-Reply-To: <412950@nixpkgs.nixlore.dev>
References: <412950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412950#issuecomment-2927254388
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpkgs-manual on 24.11 seems to have been broken by #412102.

I assume the nixpkgs-manual relies on its dependencies to render the related table. And for that, it now uses the pinned nixpkgs, which is actually unstable and not 24.11. So the older pypy version has been removed.
