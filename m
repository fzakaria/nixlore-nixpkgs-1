From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add electron-chromedriver
Date: Tue, 27 Feb 2024 15:49:23 +0000
Message-ID: <291414.c1966865803@nixpkgs.nixlore.dev>
In-Reply-To: <291414@nixpkgs.nixlore.dev>
References: <291414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291414#issuecomment-1966865803
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi and welcome to nixpkgs :)
Your PR looks good to me at first glance.
Thank you for following our maze of contributing guidelines and whatnot :p

One question came to mind my mind (as `chromium` maintainer) before I look any further into this though:

The "original" `chromedriver` (for `chromium`) needs to be kept in sync with each major version (which is why `chromedriver` part of our `chromium` version bumps).

I would assume this is also the case with `electron-chromedriver` and `electron`.
Can you comment on this?
We maintain multiple major versions of `electron` in nixpkgs at each time.
Do we need multiple `electron-chromedriver` version due to this as well? :eyes:
