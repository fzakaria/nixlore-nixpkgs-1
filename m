From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua51Packages.nfd: fix module not loading
Date: Sat, 04 May 2024 17:18:51 +0000
Message-ID: <309026.c2094309948@nixpkgs.nixlore.dev>
In-Reply-To: <309026@nixpkgs.nixlore.dev>
References: <309026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309026#issuecomment-2094309948
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sry if that was not clear, my suggestion was to add tests to this nix package because there are none while the source itself seems to have busted tests at least https://github.com/Alloyed/nativefiledialog/tree/master/lua/spec .
You can see how it's done at
https://github.com/NixOS/nixpkgs/blob/73cb87fe1534b9e3a37a6c3e04e7c1001f464044/pkgs/development/lua-modules/overrides.nix#L66
(hopefully it will get easier).
No commit in seven years though.
