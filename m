From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wezterm: 20240203-110809-5046fc22 -> 0-unstable-2025-01-03
Date: Sun, 05 Jan 2025 10:43:25 +0000
Message-ID: <370838.rc1903243780@nixpkgs.nixlore.dev>
In-Reply-To: <370838.rc1903197329@nixpkgs.nixlore.dev>
References: <370838@nixpkgs.nixlore.dev> <370838.rc1903197329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370838#discussion_r1903243780
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
> @@ -189,8 +154,9 @@ rustPlatform.buildRustPackage rec {
>      license = licenses.mit;
>      mainProgram = "wezterm";
>      maintainers = with maintainers; [
> -      SuperSandro2000
>        mimame
> +      SuperSandro2000

Alphabetical order (insensitive to capitalization).

It is not like the maintainers list has any specific order anyway.
