From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.duckduckgo-search: 5.3.1 -> 6.1.6
Date: Mon, 17 Jun 2024 08:09:44 +0000
Message-ID: <320471.c2172585316@nixpkgs.nixlore.dev>
In-Reply-To: <320471@nixpkgs.nixlore.dev>
References: <320471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320471#issuecomment-2172585316
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol I had created two different PRs to upgrade `python3Packages.duckduckgo-search`:

upgrade `orjson`: https://github.com/NixOS/nixpkgs/pull/320454, this updates about 3826 other packages and hence didn’t wanna club it into the same PR as upgrading `duckduckgo-search`

Once `orjson` is updated: https://github.com/NixOS/nixpkgs/pull/320457

Happy to close them in favour of this one!
