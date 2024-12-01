From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools: use version
Date: Sun, 01 Dec 2024 10:32:02 +0000
Message-ID: <359930.rc1864816504@nixpkgs.nixlore.dev>
In-Reply-To: <359930.rc1863830863@nixpkgs.nixlore.dev>
References: <359930@nixpkgs.nixlore.dev> <359930.rc1863830863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359930#discussion_r1864816504
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steam-rom-manager/package.nix b/pkgs/by-name/st/steam-rom-manager/package.nix
> @@ -10,11 +10,11 @@ appimageTools.wrapType2 rec {
> [...]
>    extraInstallCommands = let
> -    appimageContents = appimageTools.extract { inherit name src; };
> +    appimageContents = appimageTools.extract { inherit pname version src; };
>      in ''
> -      install -m 444 -D ${appimageContents}/${name}.desktop -t $out/share/applications
> -      substituteInPlace $out/share/applications/${name}.desktop \
> -        --replace 'Exec=AppRun' 'Exec=${name}'
> +      install -m 444 -D ${appimageContents}/steam-rom-manager.desktop -t $out/share/applications

I assume this is a compliment. if so, please mark it as resolved.
