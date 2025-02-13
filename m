From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaphor: 2.27.0 -> 3.0.0
Date: Thu, 13 Feb 2025 18:10:40 +0000
Message-ID: <378026.c2657377813@nixpkgs.nixlore.dev>
In-Reply-To: <378026@nixpkgs.nixlore.dev>
References: <378026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378026#issuecomment-2657377813
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Guessing this is something introduced recently then, as OfBorg didn't come across it either.

The problem was introduced with 5b1cc1e06407702e1ac512389e8d59ff3c96c5a2, which upgraded [gaphas](https://pypi.org/project/gaphas/) to 5.0.0. This now affects both version 2.27.0 and 3.0.0 of [gaphor](https://pypi.org/project/gaphor/).

@mweinelt, is gaphas==5.0.0 used actively by any other application? Would it make sense to revert this change?
