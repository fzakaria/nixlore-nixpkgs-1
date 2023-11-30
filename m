From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] [DO NOT MERGE] Temporary Plasma 6 integration branch
Date: Thu, 30 Nov 2023 09:52:13 +0000
Message-ID: <266868.c1833430282@nixpkgs.nixlore.dev>
In-Reply-To: <266868@nixpkgs.nixlore.dev>
References: <266868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266868#issuecomment-1833430282
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, but are they are co-installable they way they are being built now? And the way I see it, we still need module support for running pure plasma 5, pure plasma 6, plasma 5 desktop with support for plasma6 applications and a plasma6 desktop with support for plasma5 applications.

The last 2 are probably going to be the most commonly used configurations depending on how quickly plasma6 stabilizes.

Do you have a plan/roadmap for the implementation? And thanks again for taking this on - it’s a fairly large amount of work.
