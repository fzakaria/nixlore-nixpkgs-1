From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.beancount: 2.3.6 -> 3.1.0
Date: Tue, 18 Feb 2025 20:41:58 +0000
Message-ID: <371541.c2666887705@nixpkgs.nixlore.dev>
In-Reply-To: <371541@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541#issuecomment-2666887705
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about we put fava and beangulp in separate PRs? Those could be merged before we figure out how to deal with v2 vs v3.

I can move beancount v3 commit to separate PR. But other commits have to be in one PR, because new `fava` version depends on `beanquery` and `beangulp` and `beangulp` requires `petl` dependency.
