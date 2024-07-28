From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Sun, 28 Jul 2024 20:33:42 +0000
Message-ID: <329721.c2254636596@nixpkgs.nixlore.dev>
In-Reply-To: <329721@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#issuecomment-2254636596
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly ready for review, but there are some test failures because of mismatching mtime in `pkgsMusl.xar.tests.integrationTest` (that is, with musl in particular).
