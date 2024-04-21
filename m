From: "nicolasdumitru" <nicolasdumitru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim treesitter plugin conflicts with bundled treesitter grammer
Date: Sun, 21 Apr 2024 16:29:32 +0000
Message-ID: <282927.c2068126284@nixpkgs.nixlore.dev>
In-Reply-To: <282927@nixpkgs.nixlore.dev>
References: <282927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282927#issuecomment-2068126284
X-GitHub-Login: nicolasdumitru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neovim user here. I find this issue to be particularly weird, as I have only had issues with the vimdoc parser, not with c or lua. For context: I install neovim from nixpkgs (no overlays), I configure it in `.config/nvim` and I install all parsers in my neovim configuration with `ensure_installed = { ... }` and update the with `:TSUpdate`. I ran `:TSInstall vimdoc` and it fixed the issue completely. Why does this only happen for that particular parser?
