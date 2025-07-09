From: "svistoi" <svistoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea-actions-runner: 0.2.11 -> 0.2.12
Date: Wed, 09 Jul 2025 22:38:15 +0000
Message-ID: <423059.rc2196121657@nixpkgs.nixlore.dev>
In-Reply-To: <423059.rc2195026652@nixpkgs.nixlore.dev>
References: <423059@nixpkgs.nixlore.dev> <423059.rc2195026652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423059#discussion_r2196121657
X-GitHub-Login: svistoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitea-actions-runner/package.nix b/pkgs/by-name/gi/gitea-actions-runner/package.nix
> @@ -1,24 +1,24 @@
> [...]
> -  buildGo123Module,
> +  buildGoModule,
>    testers,
>    gitea-actions-runner,
>  }:
>  
> -buildGo123Module rec {
> +buildGoModule rec {

Giving it a try here [12892fb](https://github.com/NixOS/nixpkgs/pull/423059/commits/12892fbfd0ae8ba064ffb13e88b4d09211a3b677)

I'm not super familiar with this pattern.

I'll squash if this conversation is resolved and it's what you mean.
