From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: add support for experimental features
Date: Thu, 25 Jan 2024 14:27:09 +0000
Message-ID: <280554.c1910322054@nixpkgs.nixlore.dev>
In-Reply-To: <280554@nixpkgs.nixlore.dev>
References: <280554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280554#issuecomment-1910322054
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, looks like those include Web APIs (e.g. CSS features) so we should really **not** enable them by default.
> 
> For example, a website could have been using CSS grid, a feature that would have been previously ignored. Because it had been unstable at the time, I can imagine enabling it could have broken such website’s layout, or even crashed Epiphany and other webkitgtk based browsers.

So the pr in it current state should be good, since experimental is not enabled by with this, right?
