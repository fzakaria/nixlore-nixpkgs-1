From: "starzation" <starzation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: refactor `harePackages` into `hareThirdParty`
Date: Fri, 01 Dec 2023 10:11:52 +0000
Message-ID: <269946.c1835822554@nixpkgs.nixlore.dev>
In-Reply-To: <269946@nixpkgs.nixlore.dev>
References: <269946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269946#issuecomment-1835822554
X-GitHub-Login: starzation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that makesens renaming `harePackages` into `hareThirdParty` to help confuse.

However, the other language packages such as `python` and `nodejs` are naming this way and has no issues with `nodePackages` naming.

Also, it should be name `hareLibraries`, `hareExetended` or something else because in there website they call it this way[1], `hareThirdParty` is can be also confuse with [hare-third-party-support](https://harelang.org/platforms#third-party-support) and [third-party-tool](https://harelang.org/tools/)

**Edit:** Look they also call libraries with `third-party`[2], Maybe you can ignore my comment

[1] - https://harelang.org/extended/
[2] - https://harelang.org/distributions/

@onemoresuza @pbsds (Sorry for ping if it anoy you)
