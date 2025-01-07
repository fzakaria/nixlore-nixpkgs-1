From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wezterm: 20240203-110809-5046fc22 -> 0-unstable-2025-01-03
Date: Tue, 07 Jan 2025 15:25:33 +0000
Message-ID: <370838.rc1905622548@nixpkgs.nixlore.dev>
In-Reply-To: <370838.rc1903197329@nixpkgs.nixlore.dev>
References: <370838@nixpkgs.nixlore.dev> <370838.rc1903197329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370838#discussion_r1905622548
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

That's new to me. I always thought the first person is kinda the "main" one and the others are secondaries but good to know! I try to remember that for the future.
