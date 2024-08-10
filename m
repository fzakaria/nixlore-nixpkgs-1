From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add aiosonic and onecache dependency
Date: Sat, 10 Aug 2024 16:49:51 +0000
Message-ID: <332808.c2282207517@nixpkgs.nixlore.dev>
In-Reply-To: <332808@nixpkgs.nixlore.dev>
References: <332808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332808#issuecomment-2282207517
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello @gador and thank you for your extensive and caring review!
> 
> I disagree on disabling tests that require network however. They only require local networking and disabling them is pretty much equal to no tests at all.

Not all tests are disabled. There is still a good number of tests which aren't skipped. You can check by applying those changes and watching the build log. I very much prefer some tests to no tests at all. This at least gives us a better chance to catch regressions caused by other packages (which get checked by `nixpkgs-review`)
