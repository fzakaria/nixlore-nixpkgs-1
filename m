From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages: update on 2025-05-18
Date: Mon, 19 May 2025 02:43:52 +0000
Message-ID: <408546.c2889456119@nixpkgs.nixlore.dev>
In-Reply-To: <408546@nixpkgs.nixlore.dev>
References: <408546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408546#issuecomment-2889456119
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> substituteStream() in derivation lua5.1-fzf-lua-0.0.1896-1: ERROR: pattern 111 doesn't match anything in file 'tests/screenshots/tests-file-ui_spec.lua---files()---executable---1-+-args-{-'fd'-}'

Oh, looks like something changed in their test suite. I'll take a look.
