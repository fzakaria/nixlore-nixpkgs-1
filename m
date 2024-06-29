From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: remove dependency on`linuxPackages.nvidia_x11`, use `autoAddDriverRunpath` instead
Date: Sat, 29 Jun 2024 08:45:36 +0000
Message-ID: <323249.c2198051726@nixpkgs.nixlore.dev>
In-Reply-To: <323249@nixpkgs.nixlore.dev>
References: <323249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323249#issuecomment-2198051726
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> package = (import nixpkgsPr { import (pkgs) system; config.allowUnfree = true; }).ollama;
> ```
> 
> or if you have `system` in scope:
> 
> ```nix
> package = (import nixpkgsPr { import system; config.allowUnfree = true; }).ollama;
> ```

Thx, i searching how to configure allowUnfree ^^ 

This > package = (import nixpkgsPr { import (pkgs) system; config.allowUnfree = true; }).ollama; works (For building)
