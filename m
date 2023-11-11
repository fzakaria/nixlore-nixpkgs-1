From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Test the perf impact of inheriting from lib
Date: Sat, 11 Nov 2023 20:51:22 +0000
Message-ID: <266886.c1806914278@nixpkgs.nixlore.dev>
In-Reply-To: <266886@nixpkgs.nixlore.dev>
References: <266886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266886#issuecomment-1806914278
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oooh nice. I did not consider that more of the `maybeThunk` optimization becomes effective (`nrAvoided`). Those lookups also caused allocations!
