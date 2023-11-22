From: "deadendpl" <deadendpl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cp-p: init
Date: Wed, 22 Nov 2023 19:08:38 +0000
Message-ID: <269005.c1823339891@nixpkgs.nixlore.dev>
In-Reply-To: <269005@nixpkgs.nixlore.dev>
References: <269005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269005#issuecomment-1823339891
X-GitHub-Login: deadendpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following some of advices I used `makeFlags` to set variables inside `Makefile` so `installPhase` is now useless.
I also moved my package to `pkgs/by-name`
I also added myself to maintainer list.

If there are any more issues or mistakes please tell me about them.
