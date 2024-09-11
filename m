From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider using python3Full for home-assistant
Date: Wed, 11 Sep 2024 15:03:40 +0000
Message-ID: <341001.c2343934670@nixpkgs.nixlore.dev>
In-Reply-To: <341001@nixpkgs.nixlore.dev>
References: <341001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341001#issuecomment-2343934670
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wondering if we should just override `bluezSupport`, so we don't pull in x11 dependencies onto headless systems. I'm also not fond of the increased build and review cost of an overriden python package.

I think the best course of action is to understand why `bluezSupport` is not available in the default interpreter, and see if we can work around that.
