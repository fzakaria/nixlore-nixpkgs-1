From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mimalloc: portability improvements
Date: Wed, 21 Jan 2026 18:15:19 +0000
Message-ID: <415633.c3780304431@nixpkgs.nixlore.dev>
In-Reply-To: <415633@nixpkgs.nixlore.dev>
References: <415633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415633#issuecomment-3780304431
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please structure the commits into atomic units. The third commit (apply changes from code review) should not exist at all, instead the respective commits should be amended directly. The first commit changes a ton of stuff, where some changes are refactors (e.g. the finalAttrs stuff, maybe others) and other things probably do the advertised portability changes. Please split this into multiple commits each doing a single logical thing. (the finalAttrs refactor can probably go in the same commit as the rev->tag change and maybe other changes, as long as they are clean refactors - for example a clean initial change to refactor `cmakeFlags`, before new options are added etc...).
