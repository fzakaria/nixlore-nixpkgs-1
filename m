From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libpq: init at 17.2
Date: Sun, 19 Jan 2025 11:56:04 +0000
Message-ID: <359659.c2600827687@nixpkgs.nixlore.dev>
In-Reply-To: <359659@nixpkgs.nixlore.dev>
References: <359659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359659#issuecomment-2600827687
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try building `pkgsStatic.libpq` and `pkgsStatic.postgresql` on **darwin**. libpq succeeds - and is fairly quick to build*, because of fewer dependencies. Building the full postgresql pulls in some other dependencies, takes **a lot longer** - and then the build eventually fails while building a static perl.**

Addition: The same happens for me on `pkgsCross.x86_64-freebsd.postgresql` vs `pkgsCross.x86_64-freebsd.libpq`. I can build libpq for freebsd, but not the full postgresql, yet.
