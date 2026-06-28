From: "FelixLusseau" <FelixLusseau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: kDrive
Date: Sun, 28 Jun 2026 11:04:30 +0000
Message-ID: <380995.c4825887417@nixpkgs.nixlore.dev>
In-Reply-To: <380995@nixpkgs.nixlore.dev>
References: <380995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380995#issuecomment-4825887417
X-GitHub-Login: FelixLusseau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @nicolas-goudry, sorry for the delay too !

As I said, Claude AI is doing so much and your derivation is really simpler than mine.

If I remember well, I added parallel building to accelerate the build because kDrive is heavy to build but I don't know if it has a real effect 😅

I tested your derivation in 3.8.5 and it seems to work well. I will open the PR with it.
