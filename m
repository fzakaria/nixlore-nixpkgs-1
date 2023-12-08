From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rare: 1.10.3 -> 1.10.7
Date: Fri, 08 Dec 2023 14:51:50 +0000
Message-ID: <272763.rc1420596820@nixpkgs.nixlore.dev>
In-Reply-To: <272763.patch.780e8ab5a873@nixpkgs.nixlore.dev>
References: <272763@nixpkgs.nixlore.dev> <272763.patch.780e8ab5a873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272763#discussion_r1420596820
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rare/default.nix b/pkgs/games/rare/default.nix
> @@ -56,7 +53,7 @@ buildPythonApplication rec {
>  
>    meta = with lib; {
>      description = "GUI for Legendary, an Epic Games Launcher open source alternative";
> -    homepage = "https://github.com/Dummerle/Rare";
> +    homepage = "https://github.com/RareDevs/Rare";
>      maintainers = with maintainers; [ wolfangaukang ];
>      license = licenses.gpl3Only;
>      platforms = platforms.linux;

```suggestion
    platforms = platforms.linux;
    mainProgram = "rare";
```
A small addition to help with `nix run nixpkgs#rare`
