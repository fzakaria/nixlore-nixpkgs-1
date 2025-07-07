From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea-actions-runner: 0.2.11 -> 0.2.12
Date: Mon, 07 Jul 2025 12:12:59 +0000
Message-ID: <423059.rc2189883192@nixpkgs.nixlore.dev>
In-Reply-To: <423059.patch.d48f3a2948ef@nixpkgs.nixlore.dev>
References: <423059@nixpkgs.nixlore.dev> <423059.patch.d48f3a2948ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423059#discussion_r2189883192
X-GitHub-Login: Aleksanaa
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

```suggestion
buildGoModule rec {
```
