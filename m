From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azure-cli-extensions.containerapp: init at 0.3.53
Date: Tue, 16 Jul 2024 05:43:40 +0000
Message-ID: <326954.c2230070646@nixpkgs.nixlore.dev>
In-Reply-To: <326954@nixpkgs.nixlore.dev>
References: <326954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326954#issuecomment-2230070646
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I pushed the updates as requested. When running `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` I got this error at the end, which I am not sure is something I have to fix, please let me know and I'll work on it:
>
> ```
> azure-cli-extensions.containerapp azure-cli-extensions.containerapp.dist
> 
> error: build log of '/nix/store/mhz2vz92pmg8cz6ziwrx5zrkf5sxqh35-python3.11-containerapp-0.3.53.drv^*' is not available
> error: build log of '/nix/store/mhz2vz92pmg8cz6ziwrx5zrkf5sxqh35-python3.11-containerapp-0.3.53.drv^*' is not available
> ```
Unsure what went wrong on your side, it builds fine for me:

Result of `nixpkgs-review pr 326954` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- azure-cli-extensions.containerapp
- azure-cli-extensions.containerapp.dist
