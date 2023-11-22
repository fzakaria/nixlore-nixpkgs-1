From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maestral-gui: fix crash on wayland by using `qtwayland` and `qt6.callPackage`
Date: Wed, 22 Nov 2023 02:22:22 +0000
Message-ID: <268978.rc1401426275@nixpkgs.nixlore.dev>
In-Reply-To: <268978.patch.e7d2400cd75a@nixpkgs.nixlore.dev>
References: <268978@nixpkgs.nixlore.dev> <268978.patch.e7d2400cd75a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268978#discussion_r1401426275
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/maestral-qt/default.nix b/pkgs/applications/networking/maestral-qt/default.nix
> @@ -28,6 +29,7 @@ python3.pkgs.buildPythonApplication rec {
>    ];
>  
>    buildInputs = [
> +    qtwayland
>      qt6.qtbase
>      qt6.qtsvg  # Needed for the systray icon

```suggestion
    qtbase
    qtsvg  # Needed for the systray icon
```
