From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mupdf-headless: init at 1.23.6
Date: Thu, 11 Jan 2024 20:23:54 +0000
Message-ID: <280285.c1887907012@nixpkgs.nixlore.dev>
In-Reply-To: <280285@nixpkgs.nixlore.dev>
References: <280285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280285#issuecomment-1887907012
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why remove `desktopToDarwinBundle`?

I'm not doing so.

> Making `desktopToDarwinBundle` depend on whether or not it's being built "headless" should be sufficient, no?

That's exactly what this change does.
