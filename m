From: "66Leo66" <66Leo66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: allow selecting qt5 or 6 and gtk3 or 4
Date: Sat, 09 Mar 2024 12:54:19 +0000
Message-ID: <292148.c1986849689@nixpkgs.nixlore.dev>
In-Reply-To: <292148@nixpkgs.nixlore.dev>
References: <292148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292148#issuecomment-1986849689
X-GitHub-Login: 66Leo66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Just upgraded to KDE 6, got a broken vivaldi and finally managed to bring it up using `vivaldi --disable-features=AllowQt`.
> 
> Thank you for providing this workaround! I held off upgrading to Plasma 6 just because of this regression!
> 
> I realize there are too many packages to test, but browsers are some of the core and highly personalized software that people can't function without.

I'm glad you find it helpful! And yes, really, it's frustrating when a browser is completely broken, and even more so when a fix PR remains inactive for a week.
Not to blame anyone though. The volume of nixpkgs issues and prs is overwhelming I guess.
