From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luaPackages: update on 2024-08-07
Date: Fri, 09 Aug 2024 16:18:18 +0000
Message-ID: <333087.c2278303649@nixpkgs.nixlore.dev>
In-Reply-To: <333087@nixpkgs.nixlore.dev>
References: <333087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333087#issuecomment-2278303649
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `rehex` only seems to depend on `busted`, which hasn't been changed in this PR.

Okay so `rehex` "fails" because its dependency `botan` is broken. This is the case on `master` and not a regression introduced in this PR.

Merging.
