From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nixpkgs: Properly validate and merge nixpkgs config
Date: Thu, 07 Dec 2023 21:11:29 +0000
Message-ID: <272686.c1846118815@nixpkgs.nixlore.dev>
In-Reply-To: <272686@nixpkgs.nixlore.dev>
References: <272686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272686#issuecomment-1846118815
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/272764

Edit: Now merged, `lib.types.boolByOr` can (and should) now be used for the `allowedInsecurePredicate` and `allowedUnfreePredicate` options :)
