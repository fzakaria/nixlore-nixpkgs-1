From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: update on 2025-03-29
Date: Sat, 29 Mar 2025 13:49:26 +0000
Message-ID: <394321.c2763373188@nixpkgs.nixlore.dev>
In-Reply-To: <394321@nixpkgs.nixlore.dev>
References: <394321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394321#issuecomment-2763373188
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 394321 --package vimPlugins`
> ### `x86_64-linux`
> ❌ 2 packages failed to build:
> 
>     * vimPlugins.nvim-highlight-colors
> 
>     * vimPlugins.vim-isort
> 
> 
> ✅ 2066 packages built:

I haven't looked into what's required to fix those 2 with their latest updates, so If you don't want to either. You can just revert those 2 

EDIT: looks like highlight-colors is just a `nvimSkipModules` update. 

On a positive note, the ocamllex hash mismatch is gone
