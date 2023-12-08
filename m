From: "chasecaleb" <chasecaleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sauce-connect: 4.5.4 -> 4.9.1
Date: Fri, 08 Dec 2023 05:06:55 +0000
Message-ID: <272774.c1846553975@nixpkgs.nixlore.dev>
In-Reply-To: <272774@nixpkgs.nixlore.dev>
References: <272774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272774#issuecomment-1846553975
X-GitHub-Login: chasecaleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, OfBorg evaluations won't complete since this package is unfree. I know it's expected for OfBorg not to evaluate it, but it looks like two of the GitHub actions are stuck as "queued" even though they already failed. Is that supposed to happen?

It's these two: 
1. https://github.com/NixOS/nixpkgs/pull/272774/checks?check_run_id=19437545360
2. https://github.com/NixOS/nixpkgs/pull/272774/checks?check_run_id=19437545242
