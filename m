From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.cord-nvim: init at 2024-07-19
Date: Fri, 12 Jul 2024 06:19:58 +0000
Message-ID: <319576.c2224853304@nixpkgs.nixlore.dev>
In-Reply-To: <319576@nixpkgs.nixlore.dev>
References: <319576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319576#issuecomment-2224853304
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will probably won't work as is as the plugin is partly written in rust and this needs to be compiled.
Have a look at the `sniprun`, `codesnap-nvim` or `nvim-spectre` examples for inspiration (in `overrides.nix`).
