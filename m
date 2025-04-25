From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: package failing with GCC 14
Date: Fri, 25 Apr 2025 09:14:26 +0000
Message-ID: <388196.c2829839661@nixpkgs.nixlore.dev>
In-Reply-To: <388196@nixpkgs.nixlore.dev>
References: <388196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388196#issuecomment-2829839661
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Tracking things is good and important, i'd totally agree. And in fact, i have done similar, e.g. in https://github.com/NixOS/nixpkgs/pull/398783. My intention was not to devalue tracking or efforts to fix stuff.

However, i recently started tracking unmaintained packages, unused dependencies, upstream-archived packages and similar (tools for these are very WIP and most are not released to the public yet). Quite some packages here on that list are part of my wip "naughty-list". In fact, i did already drop some of them, e.g. https://github.com/NixOS/nixpkgs/pull/400308 and https://github.com/NixOS/nixpkgs/pull/390204. And of this list, certainly not all are irrelevant, e.g. perl Wx is a dependency for slic3r which i'd like to fix.

Overall i'd say this is indeed good important work - But there is packages here (e.g. `convertlit`, unmaintained upstream since 2004) that really have no business being supported.
