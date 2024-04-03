From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimPlugins.nvim-nio: init at 2024-04-02
Date: Wed, 03 Apr 2024 22:11:49 +0000
Message-ID: <301342.c2035690400@nixpkgs.nixlore.dev>
In-Reply-To: <301342@nixpkgs.nixlore.dev>
References: <301342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301342#issuecomment-2035690400
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > /nix/store/v5lsd029lz5lfhamivbgqyp3zdv94ah2-stdenv-linux/setup: line 1580: nix_debug: command not found
       For full logs, run 'nix log /nix/store/lf8ca33a14z41hn3rnsmydadfiwk2jx0-lua5.1-fzf-lua-0.0.1195-1-unstable-2024-04-03.drv'.
```
this fails because of a function used in the lua ecosystem not imported in this scenario. Cant have a look right now
