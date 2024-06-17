From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.duckduckgo-search: 5.3.1 -> 6.1.6
Date: Mon, 17 Jun 2024 16:17:48 +0000
Message-ID: <320457.c2173825791@nixpkgs.nixlore.dev>
In-Reply-To: <320457@nixpkgs.nixlore.dev>
References: <320457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320457#issuecomment-2173825791
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol `pyreqwest-impersonate` is not in `staging`. Anyways, I was thinking that since `duckduckgo-search` will not update multiple packages, we can wait until `orjson` reaches `master` and then we can merge this?

Edit: `pyreqwest-impersonate` is required to replace `curl-cffi` in `duckduckgo-search`
