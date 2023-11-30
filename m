From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.escapeRegex: fix with `boost::regex` implementation
Date: Thu, 30 Nov 2023 23:49:50 +0000
Message-ID: <271245.c1834876354@nixpkgs.nixlore.dev>
In-Reply-To: <271245@nixpkgs.nixlore.dev>
References: <271245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271245#issuecomment-1834876354
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a Nix regression that should just get reverted. Nixpkgs is the best test suite we have for Nix, if there's a regression for Nixpkgs there will also be regressions for third-parties.

I submitted a revert PR here: https://github.com/NixOS/nix/pull/9508
