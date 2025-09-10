From: "barsikus007" <barsikus007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop: WebApp crashes whole app
Date: Wed, 10 Sep 2025 11:36:19 +0000
Message-ID: <424868.c3274557319@nixpkgs.nixlore.dev>
In-Reply-To: <424868@nixpkgs.nixlore.dev>
References: <424868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424868#issuecomment-3274557319
X-GitHub-Login: barsikus007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I researched, that there is some qt patches in official static build of telegram, and [one of them](https://github.com/desktop-app/patches/commit/260b53ba74546d0dc81ccdd695eddde5330540f1) fixes this bug.
I built qtwayland with this patch and linked it with LD_LIBRARY_PATH and crashes gone

There is also other issues [like that](https://github.com/telegramdesktop/tdesktop/issues/28747), which is fixed by patches above

Afaik, other distros (at least arch) doesn't include these patches in their packages

Maybe we should implement that first?
