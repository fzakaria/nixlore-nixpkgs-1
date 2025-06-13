From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ukmm: add desktop file
Date: Fri, 13 Jun 2025 19:23:32 +0000
Message-ID: <416364.rc2145923437@nixpkgs.nixlore.dev>
In-Reply-To: <416364.rc2144648942@nixpkgs.nixlore.dev>
References: <416364@nixpkgs.nixlore.dev> <416364.rc2144648942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416364#discussion_r2145923437
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uk/ukmm/package.nix b/pkgs/by-name/uk/ukmm/package.nix
> @@ -70,6 +73,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "Breath of the Wild Mod Manager";
> +      exec = "ukmm";
> +      icon = "ukmm";
> +      desktopName = "UKMM";
> +      categories = [
> +        "Game"

I added what you suggested, but I can't seem to be able to click on gamebanana and get something to happen on ukmm end, even if I select ukmm as the target specifically when the browser asks.
