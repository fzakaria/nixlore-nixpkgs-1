From: "svistoi" <svistoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea-actions-runner: 0.2.11 -> 0.2.12
Date: Mon, 07 Jul 2025 23:01:44 +0000
Message-ID: <423059.rc2191151872@nixpkgs.nixlore.dev>
In-Reply-To: <423059.rc2189883192@nixpkgs.nixlore.dev>
References: <423059@nixpkgs.nixlore.dev> <423059.rc2189883192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423059#discussion_r2191151872
X-GitHub-Login: svistoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitea-actions-runner/package.nix b/pkgs/by-name/gi/gitea-actions-runner/package.nix
> @@ -1,24 +1,24 @@
> [...]
> -  buildGo123Module,
> +  buildGo124Module,
>    testers,
>    gitea-actions-runner,
>  }:
>  
> -buildGo123Module rec {
> +buildGo124Module rec {

Thanks, I assume master branch won't revert to set buildGoModule below 124. 

I'm going to apply the suggestion, @techknowlogick let me know if you have a strong preference to keep it explicit at 1.24
