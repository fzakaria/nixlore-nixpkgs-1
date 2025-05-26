From: "DashieTM" <DashieTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript-go: init at 0-unstable-2025-05-23
Date: Mon, 26 May 2025 19:18:12 +0000
Message-ID: <410902.rc2107780762@nixpkgs.nixlore.dev>
In-Reply-To: <410902.patch.597012fb7006@nixpkgs.nixlore.dev>
References: <410902@nixpkgs.nixlore.dev> <410902.patch.597012fb7006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410902#discussion_r2107780762
X-GitHub-Login: DashieTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript-go/package.nix b/pkgs/by-name/ty/typescript-go/package.nix
> @@ -0,0 +1,56 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  unstableGitUpdater,
> +}:
> +

```suggestion
```
