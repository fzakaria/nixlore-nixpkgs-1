From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Feat/build deno package
Date: Tue, 17 Jun 2025 13:35:04 +0000
Message-ID: <407434.c2980415228@nixpkgs.nixlore.dev>
In-Reply-To: <407434@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434#issuecomment-2980415228
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just finding this due to build failures in NixOS/nixpkgs#416177

I'll skip over some of the other points like cleaning up the commits which were merged since they're already covered.

As the listed deno maintainers please in future CC @ofalvai and myself. Especially when we're put down to maintain a new package.

Deno already builds the denort binary but it's removed. The correct solution for us would probably have been to add an extra output & keep denort.
