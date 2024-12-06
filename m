From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.mingwW64.windows.mingw_w64_pthreads
Date: Fri, 06 Dec 2024 20:46:16 +0000
Message-ID: <362550.c2524146879@nixpkgs.nixlore.dev>
In-Reply-To: <362550@nixpkgs.nixlore.dev>
References: <362550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362550#issuecomment-2524146879
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream project has done some finagling with the related symbols in question since this release, as seen [here](https://sourceforge.net/p/mingw-w64/mingw-w64/ci/fc8f453e6715a673e71a3791b1288c1abebf995b/). But, unless I'm just grossly incompetent, I am not able to get that change itself to resolve my issue nor would I expect that it would based on the changes. I am going to attempt to build their head of development to see if that resolves this issue.
