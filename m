From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: Make it possible to configure using Lua
Date: Fri, 27 Jun 2025 08:11:27 +0000
Message-ID: <410308.c3012131581@nixpkgs.nixlore.dev>
In-Reply-To: <410308@nixpkgs.nixlore.dev>
References: <410308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410308#issuecomment-3012131581
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was waiting for the answer to my question to elaborate the follow up. For good or bad reasons the neovim nixpkgs code can be tricky and breaking it spurs quite the reactions. So extending the interfaces can be painful for maintainers. This needs to be tested in pkgs/applications/editors/neovim/tests/default.nix else it's bound to break.
