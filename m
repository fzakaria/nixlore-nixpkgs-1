From: "liam-murphy14" <liam-murphy14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.undetected-chromedriver: init at 3.5.4
Date: Wed, 22 May 2024 05:03:45 +0000
Message-ID: <277808.c2123872539@nixpkgs.nixlore.dev>
In-Reply-To: <277808@nixpkgs.nixlore.dev>
References: <277808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277808#issuecomment-2123872539
X-GitHub-Login: liam-murphy14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @Titaniumtown, thanks for checking it out !! I am planning to reopen a PR for the latest version of this package in some time.

Originally, I was waiting on [this PR to get merged](https://github.com/NixOS/nixpkgs/pull/309387), since I want to make sure the `undetected-chromedriver` library works on all platforms, not just those supported by the `chromedriver` package (which AFAIK, only supports Linux x64, Mac x64 and Mac ARM).

However, since there seems to be some interest in `undetected-chromedriver`, I may reopen a PR that depends on the `chromedriver` package, instead of waiting on the PR mentioned above, just so that _most_ architectures are supported in the meantime.

Thanks again for your interest, I will update this thread again when I open a PR for anything `undetected-chromedriver` related !

Cheers,
-Liam
