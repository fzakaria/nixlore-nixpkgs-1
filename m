From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.chex: temporarily disable tests on python 3.13
Date: Mon, 30 Dec 2024 00:19:43 +0000
Message-ID: <369258.c2564881349@nixpkgs.nixlore.dev>
In-Reply-To: <369258@nixpkgs.nixlore.dev>
References: <369258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369258#issuecomment-2564881349
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This may have a solution:
> 
>     * Issue in another project: [unittest.makeSuite() is deprecated in Python 3.11 and will be removed in Python 3.13 maxcountryman/flask-seasurf#107](https://github.com/maxcountryman/flask-seasurf/issues/107)
> 
>     * Their solution: https://github.com/maxcountryman/flask-seasurf/pull/119/files

Thanks for the pointers. I think that upstream is already aware. Let's just fix it on their end and disable tests in the meantime.
