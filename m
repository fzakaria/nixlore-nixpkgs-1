From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Wed, 14 May 2025 04:06:07 +0000
Message-ID: <355847.c2878591168@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2878591168
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anyone have an idea why GH actions don't detect the changed packages in this `perlPackages` PR?

- https://github.com/NixOS/nixpkgs/pull/406708

Clearly `perlPackages` is supposed to be recursed into..

https://github.com/NixOS/nixpkgs/blob/48f276a14f7ae44816ea5226d203787644fa1aeb/pkgs/top-level/all-packages.nix#L10097-L10101

It is also apparent when running `nis search`.
