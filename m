From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expat: 2.5.0 -> 2.6.0
Date: Sat, 10 Feb 2024 15:48:34 +0000
Message-ID: <287040.c1937048183@nixpkgs.nixlore.dev>
In-Reply-To: <287040@nixpkgs.nixlore.dev>
References: <287040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287040#issuecomment-1937048183
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're not actually running the cpython test suite and the regression seems to be limited to that for now, even though there exist doubts about the effective removal of the incremental parsing capability.

https://github.com/python/cpython/pull/115138#issuecomment-1932444270
