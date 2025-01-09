From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gccWithoutTargetLibc: enable langCC
Date: Thu, 09 Jan 2025 17:08:13 +0000
Message-ID: <370683.c2580838533@nixpkgs.nixlore.dev>
In-Reply-To: <370683@nixpkgs.nixlore.dev>
References: <370683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370683#issuecomment-2580838533
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to introduce a regression when building `pkgsStatic.stdenvNoLibc.cc.cc`. libstdc++ linker tests fail because the tests assume there's a libc when there isn't. Not sure how to fix this.
