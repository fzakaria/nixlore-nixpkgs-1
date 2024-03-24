From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shiori: 1.5.5 -> 1.6.0
Date: Sun, 24 Mar 2024 13:43:53 +0000
Message-ID: <296657.r1956556385@nixpkgs.nixlore.dev>
In-Reply-To: <296657@nixpkgs.nixlore.dev>
References: <296657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296657#pullrequestreview-1956556385
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The NixOS tests broke with this release.
Also we probably should add the `SHIORI_HTTP_SECRET_KEY` option to the NixOS module, and the database option probably too.

I also have some problems with bookmark caching with the module and 1.6.0, but I don't know if that's a new bug.
