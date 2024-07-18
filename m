From: "glostis" <glostis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorandr: 1.14 -> 1.15
Date: Thu, 18 Jul 2024 14:30:02 +0000
Message-ID: <328189.rc1682953135@nixpkgs.nixlore.dev>
In-Reply-To: <328189.patch.151406c8ff03@nixpkgs.nixlore.dev>
References: <328189@nixpkgs.nixlore.dev> <328189.patch.151406c8ff03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328189#discussion_r1682953135
X-GitHub-Login: glostis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/autorandr/default.nix b/pkgs/tools/misc/autorandr/default.nix
> @@ -42,9 +42,7 @@ python3.pkgs.buildPythonApplication rec {
>      installShellCompletion --cmd autorandr \
>          --bash contrib/bash_completion/autorandr \
>          --zsh contrib/zsh_completion/_autorandr \
> -        --fish contrib/fish_copletion/autorandr.fish
> -    # In the line above there's a typo that needs to be fixed in the next
> -    # release
> +        --fish contrib/fish_completion/autorandr.fish

Fixed by https://github.com/phillipberndt/autorandr/pull/357
