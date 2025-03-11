From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 4.3.9 -> 4.3.10
Date: Tue, 11 Mar 2025 20:39:15 +0000
Message-ID: <389069.rc1990096785@nixpkgs.nixlore.dev>
In-Reply-To: <389069.rc1990090159@nixpkgs.nixlore.dev>
References: <389069@nixpkgs.nixlore.dev> <389069.rc1990090159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389069#discussion_r1990096785
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
> @@ -46,6 +55,7 @@ python3.pkgs.buildPythonApplication rec {
>      maintainers = with maintainers; [
>        _0b11stan
>        charB66
> +      0xthefr34k

If you're not in that file (https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix), then you shouldn't add yourself in `exegol`.
