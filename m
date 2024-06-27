From: "C0Florent" <C0Florent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_`lua`_5.2_=E2=86=92_5.4?=
Date: Thu, 27 Jun 2024 23:20:05 +0000
Message-ID: <323016.c2195817717@nixpkgs.nixlore.dev>
In-Reply-To: <323016@nixpkgs.nixlore.dev>
References: <323016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323016#issuecomment-2195817717
X-GitHub-Login: C0Florent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for helping, I managed to get the `mgba` package to use `lua5_4` instead of the default `lua` (which the 5.2 version), by writing (in the list of packages for my user)
```nix
(mgba.override { lua = pkgs.lua5_4_compat; })
```
instead of the previous `mgba` (this rebuilt the `mgba` package locally by the way)

It was quite a challenge to do on my first day using NixOS, but I got it to work eventually. Thanks again!
