From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS driver cups-brother-hll2350dw produces output with extra margin added
Date: Sun, 05 May 2024 23:37:56 +0000
Message-ID: <309397.c2094998791@nixpkgs.nixlore.dev>
In-Reply-To: <309397@nixpkgs.nixlore.dev>
References: <309397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309397#issuecomment-2094998791
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the problem that it really likes to default to Letter instead of A4 (even ignoring defaults set in cups), maybe that's the case here?

In any case, the driver is very unreliable, e.g. double sided printing has never worked for me. I've been meaning to debug the driver further, but never got around to it.
