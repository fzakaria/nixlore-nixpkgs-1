From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea-actions-runner: 0.2.11 -> 0.2.12
Date: Wed, 09 Jul 2025 13:23:33 +0000
Message-ID: <423059.rc2195026652@nixpkgs.nixlore.dev>
In-Reply-To: <423059.patch.d48f3a2948ef@nixpkgs.nixlore.dev>
References: <423059@nixpkgs.nixlore.dev> <423059.patch.d48f3a2948ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423059#discussion_r2195026652
X-GitHub-Login: Aleksanaa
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

Would be better to use `finalAttrs` here as we are also overriding the version
