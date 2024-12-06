From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.8.1 -> 0.8.2
Date: Fri, 06 Dec 2024 15:05:28 +0000
Message-ID: <362079.c2523449371@nixpkgs.nixlore.dev>
In-Reply-To: <362079@nixpkgs.nixlore.dev>
References: <362079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362079#issuecomment-2523449371
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails on darwin with:

This is not a regression introduced by this PR.
It should be fixed at the compiler level in https://github.com/NixOS/nixpkgs/pull/362388.
