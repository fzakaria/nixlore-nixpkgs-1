From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.gstools: init at 1.5.2; python312Packages.hankel: init at 1.2.2; python312Packages.pyevtk: init at 1.2.0
Date: Sat, 27 Jul 2024 13:09:56 +0000
Message-ID: <325617.c2254145864@nixpkgs.nixlore.dev>
In-Reply-To: <325617@nixpkgs.nixlore.dev>
References: <325617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325617#issuecomment-2254145864
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hmm 😅
> 
> > nixpkgs-manual:
> > Package is missing maintainers.
> > If the package is using runCommand please make sure to inherit or list one or more maintainers.

I'm not sure why this even rebuilt `nixpkgs-manual`. This shouldn't have anything to do with these 3 new packages.

On another note: Could you change the license to `lgpl3Only` for `gstools`? (I assume that should be the correct license)
