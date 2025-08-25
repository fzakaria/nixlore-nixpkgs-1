From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.05] pypy: 7.3.17 -> 7.3.19
Date: Mon, 25 Aug 2025 10:22:59 +0000
Message-ID: <408059.c3219687279@nixpkgs.nixlore.dev>
In-Reply-To: <408059@nixpkgs.nixlore.dev>
References: <408059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408059#issuecomment-3219687279
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tests.writers.simple.pypy3NoLibs` also fails due to a failing `pyflakes` dependency for aarch64-linux on release-25.05, so this is not a regression.
