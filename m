From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gamemode: 1.7 -> 1.8.1
Date: Mon, 25 Dec 2023 09:39:35 +0000
Message-ID: <272943.rc1436036841@nixpkgs.nixlore.dev>
In-Reply-To: <272943.patch.30a6b77c41d3@nixpkgs.nixlore.dev>
References: <272943@nixpkgs.nixlore.dev> <272943.patch.30a6b77c41d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272943#discussion_r1436036841
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/gamemode/default.nix b/pkgs/tools/games/gamemode/default.nix
> @@ -100,11 +88,15 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  passthru.updateScript = nix-update-script { };
> +
>    meta = with lib; {
>      description = "Optimise Linux system performance on demand";
> -    homepage = "https://github.com/FeralInteractive/GameMode";
> +    homepage = "https://github.com/FeralInteractive/gamemode";
> +    changelog = "https://github.com/FeralInteractive/gamemode/blob/${version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/FeralInteractive/gamemode/blob/${finalAttrs.version}/CHANGELOG.md";
```
