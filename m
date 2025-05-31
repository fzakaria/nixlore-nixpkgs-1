From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/{check-shell,lib-tests}: use cachix and avoid rebuilds on maintainers-only changes
Date: Sat, 31 May 2025 15:17:28 +0000
Message-ID: <412664.c2925321916@nixpkgs.nixlore.dev>
In-Reply-To: <412664@nixpkgs.nixlore.dev>
References: <412664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412664#issuecomment-2925321916
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Package: added 0, removed 0, changed 1, Rebuild: linux 1, darwin 1

The one changed package seems to be `nixpkgs-manual`. I don't quite understand why this package would rebuild when I restructure the lib-tests? @philiptaron any idea?
