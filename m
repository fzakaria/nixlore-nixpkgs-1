From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] v8: mark vulnerable, move dependents to `nodejs.libv8`
Date: Mon, 10 Jun 2024 23:35:42 +0000
Message-ID: <315851.c2159495541@nixpkgs.nixlore.dev>
In-Reply-To: <315851@nixpkgs.nixlore.dev>
References: <315851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315851#issuecomment-2159495541
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback! I also believe that it is a better call to move to `nodejs.libv8` overall.

I'm going to update this PR to add myself as a maintainer `v8` so I can be notified if thing changes. To be honest my goal is either to get people involved or to drop the package before 24.11.

Maintaining Chromium and NodeJs  is already hard enough, I believe we should try to make it as simple as possible.

This includes, in my personal opinion,  not maintaining stuff requiring 1h+ build (on a quite modern build machine) with no active maintainers.

Personal note: maintainer of Chromium and NodeJS stuff you are awesome, thanks a lot for your work ♥️
