From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland: 0.33.1 -> 0.34.0
Date: Tue, 02 Jan 2024 22:02:28 +0000
Message-ID: <278347.rc1439902651@nixpkgs.nixlore.dev>
In-Reply-To: <278347.patch.0f1983e8a2d4@nixpkgs.nixlore.dev>
References: <278347@nixpkgs.nixlore.dev> <278347.patch.0f1983e8a2d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278347#discussion_r1439902651
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland/default.nix b/pkgs/applications/window-managers/hyprwm/hyprland/default.nix
> @@ -66,6 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
>        --replace "@HASH@" '${finalAttrs.src.rev}' \
>        --replace "@BRANCH@" "" \
>        --replace "@MESSAGE@" "" \
> +      --replace "@DATE@" "20231206" \

My bad, I was not explicit enough. In the flake we use ISO 8601 formatting, so in my case the output looks like `Date: 2023-12-27`.

I think it's more readable this way :)

EDIT: Also, that date is wrong, it should be `2024-01-01`.
