From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.scrapy
Date: Fri, 03 May 2024 05:14:50 +0000
Message-ID: <308235.c2092255060@nixpkgs.nixlore.dev>
In-Reply-To: <308235@nixpkgs.nixlore.dev>
References: <308235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308235#issuecomment-2092255060
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed in upstream [here](https://github.com/scrapy/scrapy/commit/b1fe97dc6c8509d58b29c61cf7801eeee1b409a9)

Only 1 part of 1 test is failing. Could just ignore the test for now as is proposed [here](https://github.com/NixOS/nixpkgs/pull/308157) or could bump to an unstable version since scrapy's releases seem fairly irregular / sometimes far apart
