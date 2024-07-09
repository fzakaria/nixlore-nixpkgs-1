From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove .envrc
Date: Tue, 09 Jul 2024 14:00:58 +0000
Message-ID: <325793.c2217826963@nixpkgs.nixlore.dev>
In-Reply-To: <325793@nixpkgs.nixlore.dev>
References: <325793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325793#issuecomment-2217826963
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I use this file to work with different environment variables while working with derivations

In a previous discussion I gave a bunch of workarounds: https://github.com/NixOS/nixpkgs/pull/322650#issuecomment-2191849448. Do those not work for you? I'd appreciate more info on your use case.

And if they really don't work, I'd prefer a solution of sourcing a different additional file like `.envrc.private` (the security implications seem negligible). Though _even better_ would be to allow this in direnv itself, because it's a [common feature request](https://github.com/direnv/direnv/issues/348).
