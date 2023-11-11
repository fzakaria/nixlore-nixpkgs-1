From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] package ollama-bin added
Date: Sat, 11 Nov 2023 17:01:15 +0000
Message-ID: <266586.c1806865767@nixpkgs.nixlore.dev>
In-Reply-To: <266586@nixpkgs.nixlore.dev>
References: <266586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266586#issuecomment-1806865767
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The motivation is to have as well the version directly from the maintainers.

Irrelevant.
The upstream maintainers already provide the source code, and Nixpkgs have a mature framework for building Go packages.
Also, Nix has its own cache servers. No need to duplicate stuff.

> This might be useful when breaking changes in the build step take longer to implement

In other words, if Nixpkgs maintainers are not quick enough to update the expression?

> or if one wants to compare the functionality to the "official" release.

It can be done externally. No need to maintain otherwise identical stuff.

I suggest you to create a NUR overlay.
