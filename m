From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luaPackages.luarocks: 3.11.1-1 -> 3.12.0
Date: Sun, 08 Jun 2025 23:17:48 +0000
Message-ID: <414504.c2954324726@nixpkgs.nixlore.dev>
In-Reply-To: <414504@nixpkgs.nixlore.dev>
References: <414504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414504#issuecomment-2954324726
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`luarocks-nix` worked for plenary.nvim though it now runs a different version than the luarocks it overrides. It might be a bit brittle but we will use lux soon I hope so I think it's fine. The luarocks fix is important since otherwise luarocks 3.11 run with luajit doesnt work anymore now that the luarocks.org manifest has reached a threshold size.
