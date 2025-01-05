From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wezterm: 20240203-110809-5046fc22 -> 0-unstable-2025-01-03
Date: Sun, 05 Jan 2025 05:04:03 +0000
Message-ID: <370838.rc1903197329@nixpkgs.nixlore.dev>
In-Reply-To: <370838.patch.c9e86768c1ea@nixpkgs.nixlore.dev>
References: <370838@nixpkgs.nixlore.dev> <370838.patch.c9e86768c1ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370838#discussion_r1903197329
X-GitHub-Login: SuperSandro2000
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

Why was the ordering changed here? mimame was added IIRC to support with Darwin because I don't own any supported hardware.
