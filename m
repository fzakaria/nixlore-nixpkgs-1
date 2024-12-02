From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burpsuite: 2024.10.1 -> 2024.11.1
Date: Mon, 02 Dec 2024 10:24:38 +0000
Message-ID: <360758.rc1865597484@nixpkgs.nixlore.dev>
In-Reply-To: <360758.patch.316fbb8f939a@nixpkgs.nixlore.dev>
References: <360758@nixpkgs.nixlore.dev> <360758.patch.316fbb8f939a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360758#discussion_r1865597484
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/burpsuite/package.nix b/pkgs/by-name/bu/burpsuite/package.nix
> @@ -109,7 +109,7 @@ buildFHSEnv {
>      hydraPlatforms = [ ];
>      maintainers = with maintainers; [
>        bennofs
> -      fab
> +      fabaff

This is my GitHub handle. GitHub handle and maintainer name don't have to be identical.

Needs to be reverted.
