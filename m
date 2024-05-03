From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.scrapy: fix test failure on Python 3.12
Date: Fri, 03 May 2024 17:59:24 +0000
Message-ID: <308844.c2093505276@nixpkgs.nixlore.dev>
In-Reply-To: <308844@nixpkgs.nixlore.dev>
References: <308844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308844#issuecomment-2093505276
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With scrapy-deltafetch disabled on 3.12:

Result of `nixpkgs-review pr 308844` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages built:

- python311Packages.scrapy
- python311Packages.scrapy-deltafetch
- python311Packages.scrapy-deltafetch.dist
- python311Packages.scrapy-fake-useragent
- python311Packages.scrapy-fake-useragent.dist
- python311Packages.scrapy-splash
- python311Packages.scrapy-splash.dist
- python311Packages.scrapy.dist
- python312Packages.scrapy
- python312Packages.scrapy-fake-useragent
- python312Packages.scrapy-fake-useragent.dist
- python312Packages.scrapy-splash
- python312Packages.scrapy-splash.dist
- python312Packages.scrapy.dist
