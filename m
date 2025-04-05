From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elvis: unbreak
Date: Sat, 05 Apr 2025 23:19:35 +0000
Message-ID: <392102.c2781129293@nixpkgs.nixlore.dev>
In-Reply-To: <392102@nixpkgs.nixlore.dev>
References: <392102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392102#issuecomment-2781129293
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could it make sense to add a substituteInPlace for osunix/tcaphelp.c to fix it working on darwin at the same time?

 > osunix/tcaphelp.c:135:6: error: call to undeclared function 'ioctl'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
       >   135 |         if (ioctl(ttyscr, TIOCGWINSZ, &size) >= 0)
       >       |
