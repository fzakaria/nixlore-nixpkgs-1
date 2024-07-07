From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sun, 07 Jul 2024 12:54:32 +0000
Message-ID: <294504.c2212440549@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2212440549
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Haven’t checked whether fixup commit [02e2ecd](https://github.com/NixOS/nixpkgs/commit/02e2ecd481ef03727ba4c105147627cd137227d3) still retains `$NIX_CC` and `$NIX_BINTOOLS` references when CC, CXX, LD

AFAICT from the postgres source, those `VAL_xxx` variables are only used for the pg_config view and binaries, so this should be good.
