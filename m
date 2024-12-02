From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sile, sile.dev sile.doc sile.man on darwin since 0.15.6
Date: Mon, 02 Dec 2024 13:00:26 +0000
Message-ID: <361005.c2511479205@nixpkgs.nixlore.dev>
In-Reply-To: <361005@nixpkgs.nixlore.dev>
References: <361005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361005#issuecomment-2511479205
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this perhaps stemming from [f3125d2](https://github.com/NixOS/nixpkgs/commit/f3125d2f71b8ee8f79d8ed214be1f0abbcbaf67a) @doronbehar?

Can't be, these attributes evaluate to `null` according to https://discourse.nixos.org/t/the-darwin-sdks-have-been-updated/55295 ...

TBH, I have no idea how to fix that, but I should be able to help in testing potential fixes via the community's Darwin builder.
