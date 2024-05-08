From: "albertchae" <albertchae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librecast: 0.7.0 -> 0.8.0, lcsync: 0.2.1 -> 0.3.0
Date: Wed, 08 May 2024 20:52:33 +0000
Message-ID: <310197.r2046648291@nixpkgs.nixlore.dev>
In-Reply-To: <310197@nixpkgs.nixlore.dev>
References: <310197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310197#pullrequestreview-2046648291
X-GitHub-Login: albertchae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

built locally and saw hashes matched

There is some precedent for PRs with multiple bumps
https://github.com/NixOS/nixpkgs/pull/310077
https://github.com/NixOS/nixpkgs/pull/309645

Looks like you need to change the PR title slightly

Also it won't matter if this is a single PR, but I would put the `librecast` commit first since that's a dependency for `lcsync`

Reviewed-by: albertchae <albertchae@users.noreply.github.com>
