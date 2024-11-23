From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscripten: 3.1.64 -> 3.1.73
Date: Sat, 23 Nov 2024 18:44:06 +0000
Message-ID: <343743.c2495616721@nixpkgs.nixlore.dev>
In-Reply-To: <343743@nixpkgs.nixlore.dev>
References: <343743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343743#issuecomment-2495616721
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and since we clone the source without submodules

That is configurable via `fetchSubmodules` option; doing `rg fetchSubmodules -C 10` shows several examples on nixpkgs.
