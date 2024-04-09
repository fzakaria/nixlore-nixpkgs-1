From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprland: 0.37.1 -> 0.38.1; hyprcursor: 0.1.5 -> 0.1.6; hyprlandPlugins.hy3: 0.36.0-unstable-2024-03-06 -> 0.38.0
Date: Tue, 09 Apr 2024 09:50:40 +0000
Message-ID: <301899.rc1557349214@nixpkgs.nixlore.dev>
In-Reply-To: <301899.patch.8557b3adf209@nixpkgs.nixlore.dev>
References: <301899@nixpkgs.nixlore.dev> <301899.patch.8557b3adf209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301899#discussion_r1557349214
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland/default.nix b/pkgs/applications/window-managers/hyprwm/hyprland/default.nix
> @@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
>        --replace "@HASH@" '${finalAttrs.src.rev}' \
>        --replace "@BRANCH@" "" \
>        --replace "@MESSAGE@" "" \
> -      --replace "@DATE@" "2024-03-16" \
> +      --replace "@DATE@" "2024-04-02" \

```suggestion
      --replace "@DATE@" "2024-04-06" \
```
