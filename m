From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangayomi: init at 0.1.61
Date: Mon, 05 Feb 2024 15:58:56 +0000
Message-ID: <283193.c1927322234@nixpkgs.nixlore.dev>
In-Reply-To: <283193@nixpkgs.nixlore.dev>
References: <283193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283193#issuecomment-1927322234
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm curious to see what the issue with one of the build steps is. If you have time to make a draft from-source PR, we'd very much appreciate it. Hopefully we can get the Dart support to the point where anything can be built - I thought we were pretty much there already.

The main issue isn't with flutter/dart itself, but that fact that the `rinf` package is trying to interop with `rust`.

I have opened another PR
