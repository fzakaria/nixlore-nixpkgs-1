From: "sdier" <sdier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update moto and dependency py-partiql-parser to latest versions
Date: Sun, 26 Nov 2023 21:48:53 +0000
Message-ID: <269922.c1826906477@nixpkgs.nixlore.dev>
In-Reply-To: <269922@nixpkgs.nixlore.dev>
References: <269922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269922#issuecomment-1826906477
X-GitHub-Login: sdier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I'll note is that I did run this in a loop for some time across two hosts and still triggered failures eventually.  (aarch64 and x86, one in about 2 hours, the other in about 3.5 hours, I think in about roughly 30 and 45 test executions respectively)  I don't really think disabling various tests is going to be productive, but reducing the flakiness from 1/7 is useful.
