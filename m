From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: support enableParallelChecking
Date: Mon, 30 Jun 2025 06:54:34 +0000
Message-ID: <421048.c3018012123@nixpkgs.nixlore.dev>
In-Reply-To: <421048@nixpkgs.nixlore.dev>
References: <421048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421048#issuecomment-3018012123
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand the question.

I probably explained it bad.

I've ran `` rg "enableParallelBuilding = false;" -C 100 pkgs/ | rg meson`` and found two packages which maybe would need some code change but according to the comments there issues where about actual build failures, not test failures, so should be all good.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/search/recoll/default.nix#L202
https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ge/gedit/package.nix#L88

---

In addition to that I think we should update https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/meson.section.md#honored-variables-meson-honored-variables
