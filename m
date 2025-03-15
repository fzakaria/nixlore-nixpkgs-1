From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: generate static executables when isStatic
Date: Sat, 15 Mar 2025 12:47:06 +0000
Message-ID: <390021.c2726499899@nixpkgs.nixlore.dev>
In-Reply-To: <390021@nixpkgs.nixlore.dev>
References: <390021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390021#issuecomment-2726499899
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems like a desired change.

Agreed.

> On FreeBSD, the pkgsStatic stdenv is actually incapable of building dynamic executables, so this is required.

How much is this by (our) design and how by "we couldn't make it work otherwise"?

I think even in `pkgsStatic` some dynamic executables must be built, see my comment in https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-2646471300. Otherwise we can't reasonably build a lot of modular packages.
