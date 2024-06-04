From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: hadrian patch fix for fully_static
Date: Tue, 04 Jun 2024 12:40:05 +0000
Message-ID: <317175.c2147436123@nixpkgs.nixlore.dev>
In-Reply-To: <317175@nixpkgs.nixlore.dev>
References: <317175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317175#issuecomment-2147436123
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can also only turn on this patch when `enableShared` is `false`, to make it less intrusive.

Edit: Started typing that before the previous comment was posted.
