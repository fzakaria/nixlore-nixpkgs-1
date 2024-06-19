From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: build from source code with jbr-no-jcef-17
Date: Wed, 19 Jun 2024 10:50:29 +0000
Message-ID: <320808.c2178371356@nixpkgs.nixlore.dev>
In-Reply-To: <320808@nixpkgs.nixlore.dev>
References: <320808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320808#issuecomment-2178371356
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can see how removing the duplication would make things more complex, so the trade-off seems fair.

I also think we can (and maybe should?) remove jdk 17 in unstable when 2024.2 is releases as – to my understanding – it's fully based on jdk 21.

> @leona-ya I am considering reopening https://github.com/NixOS/nixpkgs/pull/320161 and adding this commit if everything works. Is it okay?

I think yes. I would wait for a few days tho to see if other regressions occur.
