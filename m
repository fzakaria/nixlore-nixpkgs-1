From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: init at 0.5.0
Date: Wed, 20 Nov 2024 18:50:59 +0000
Message-ID: <357237.rc1850825584@nixpkgs.nixlore.dev>
In-Reply-To: <357237.patch.ddb939709f59@nixpkgs.nixlore.dev>
References: <357237@nixpkgs.nixlore.dev> <357237.patch.ddb939709f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357237#discussion_r1850825584
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
> @@ -0,0 +1,49 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  television,
> +  rustPlatform,
> +  nix-update-script,
> +  testers,
> +}:

Being nitpicky, but convention is to order inputs in the order they are used, so:
```suggestion
{
  lib,
  rustPlatform,
  fetchFromGitHub,
  testers,
  television,
  nix-update-script,
}:
```
