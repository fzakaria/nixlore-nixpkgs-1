From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hook.sh: split out `cmakeDefaultFlags`
Date: Wed, 21 Aug 2024 20:20:11 +0000
Message-ID: <335682.r2251863222@nixpkgs.nixlore.dev>
In-Reply-To: <335682@nixpkgs.nixlore.dev>
References: <335682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335682#pullrequestreview-2251863222
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first two commits LGTM. We'll need to assume that the order of flags for cmake doesn't matter, though.

The last commit says:

> This enables developers to get the default CMake flags provided by Nixpkgs without having to use cmakeConfigurePhase.

I don't understand the reason for that last commit, yet. Why is that important, what would you do with those flags?
