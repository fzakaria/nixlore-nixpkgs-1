From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.windows-nvim: dependency not found
Date: Sat, 13 Jul 2024 22:47:50 +0000
Message-ID: <312050.c2227123367@nixpkgs.nixlore.dev>
In-Reply-To: <312050@nixpkgs.nixlore.dev>
References: <312050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312050#issuecomment-2227123367
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can you check if this still happens on unstable ?

@teto yes, putting `windows-nvim` to nvim plugins and running `nvim -c "=require('windows').setup()"` will fail with the same error message: `E5108: Error executing lua ...ovimPackages/start/animation.nvim/lua/animation/init.lua:1: module 'middleclass' not found:`. See https://github.com/NixOS/nixpkgs/pull/312311#issuecomment-2220371961 for explanation.
