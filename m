From: "TerrorJack" <TerrorJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hashable-1.4.5.0 will break build purity of Haskell packages
Date: Sun, 09 Jun 2024 13:14:24 +0000
Message-ID: <318321.c2156602703@nixpkgs.nixlore.dev>
In-Reply-To: <318321@nixpkgs.nixlore.dev>
References: <318321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318321#issuecomment-2156602703
X-GitHub-Login: TerrorJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: after taking a quick look at output of `$CC -march=native -v` in a nix shell, the `-march=native` seems to be automatically rewritten to `'-mtune=generic' '-march=x86-64'`. So it seems we're good here, feel free to close this issue any time, but it would be nice for someone more familiar with wrapper logic to take a closer look to confirm.
