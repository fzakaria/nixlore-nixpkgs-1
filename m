From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce 10.13 Libc
Date: Mon, 03 Jun 2024 19:59:25 +0000
Message-ID: <273012.c2146012485@nixpkgs.nixlore.dev>
In-Reply-To: <273012@nixpkgs.nixlore.dev>
References: <273012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273012#issuecomment-2146012485
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Repro: `nix-build --expr 'let pkgs = import ./. { }; in builtins.attrValues pkgs.darwin."10.13.6"'`
