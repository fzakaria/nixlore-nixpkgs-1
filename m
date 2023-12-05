From: "dotemup" <dotemup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wsjtx: unvendor hamlib
Date: Tue, 05 Dec 2023 19:11:40 +0000
Message-ID: <266355.c1841461292@nixpkgs.nixlore.dev>
In-Reply-To: <266355@nixpkgs.nixlore.dev>
References: <266355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266355#issuecomment-1841461292
X-GitHub-Login: dotemup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes current release working as expected. Had to re-evaluate proper split as it was working improperly for so long by switching A/B previously instead of just using B frequency when split is enabled properly. 

Haven't had any issues since the weird segfault issues on one of the builds when switching between direct and with flrig.

All tested and working in latest for FT818 for direct and with flrig.
