From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcllib: 1.21 -> 2.0
Date: Wed, 16 Oct 2024 14:50:49 +0000
Message-ID: <349026.r2372750524@nixpkgs.nixlore.dev>
In-Reply-To: <349026@nixpkgs.nixlore.dev>
References: <349026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349026#pullrequestreview-2372750524
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The build log is full of critcl failures. ~~It seems to require tcl 9.0 (#344852), so let's wait for that to become default in nixpkgs before updating.~~ edit: according to the changelog 8.6 and 8.5 are fine too https://core.tcl-lang.org/tcllib/doc/tcllib-2-0/support/releases/history/README-2.0.md
