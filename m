From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.fzf-tmux-url unstable-2021-12-27 -> unstable-2024-04-14
Date: Tue, 30 Apr 2024 06:35:45 +0000
Message-ID: <307895.c2084483900@nixpkgs.nixlore.dev>
In-Reply-To: <307895@nixpkgs.nixlore.dev>
References: <307895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307895#issuecomment-2084483900
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I attempted to run `nix-review` but was getting the following error:
> 
> ```
> Failed to list packages: nix-env failed with exit code -9
> ```

Looks like nix-env went out of memory. I need to switch over to use nix-eval-jobs internally...
Until than you can open a PR and wait until ofborg is finished evaluating. Than you will be able to build without having to evaluate nixpkgs.
