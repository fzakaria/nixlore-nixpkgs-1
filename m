From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.torch[-bin]: 2.5.1 -> 2.6.0
Date: Wed, 16 Apr 2025 13:34:18 +0000
Message-ID: <377785.c2809612302@nixpkgs.nixlore.dev>
In-Reply-To: <377785@nixpkgs.nixlore.dev>
References: <377785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377785#issuecomment-2809612302
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When merging this into staging, `python312Packages.torch` now fails due to unrelated reasons (other regressions in staging).

I kicked off a build starting with 167ef0417008ac6fce811cc077afa116ecda395e (from https://github.com/NixOS/nixpkgs/pull/398407) as a base, then cherry-picking in these 6 commits, trying to reproduce https://github.com/NixOS/nixpkgs/pull/398407#issuecomment-2801814034.

Assuming this succeeds, I'd personally feel happy to merge this in. @prusnak, WDYT?
