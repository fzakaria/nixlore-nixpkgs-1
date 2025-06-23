From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-plantuml: 0.8.0 -> 0.8.0-unstable-2022-12-28; fix build
Date: Mon, 23 Jun 2025 09:04:28 +0000
Message-ID: <418926.c2995585383@nixpkgs.nixlore.dev>
In-Reply-To: <418926@nixpkgs.nixlore.dev>
References: <418926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418926#issuecomment-2995585383
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My question would rather be whether to remove it if it isn't developed anymore... 😆

Since this is a leaf package, IMO whether to drop it mainly depends on two things:

 - If upstream repo is truly archived or completely unmaintained.
 - If barely anyone is using it.

Right now, since someone still opened an issue about build failures, it shows there's at least some interest. So we can keep it for now, and if it breaks again later and turns out hard to fix, then we can drop it.
