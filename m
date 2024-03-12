From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caido: 0.29.2 -> 0.33.0
Date: Tue, 12 Mar 2024 21:08:53 +0000
Message-ID: <295356.rc1522117765@nixpkgs.nixlore.dev>
In-Reply-To: <295356.patch.01051e7f000c@nixpkgs.nixlore.dev>
References: <295356@nixpkgs.nixlore.dev> <295356.patch.01051e7f000c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295356#discussion_r1522117765
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caido/package.nix b/pkgs/by-name/ca/caido/package.nix
> @@ -21,8 +21,6 @@ in appimageTools.wrapType2 {
>    extraInstallCommands = ''
>      mv $out/bin/${pname}-${version} $out/bin/${pname}
>      install -m 444 -D ${appimageContents}/caido.desktop -t $out/share/applications
> -    substituteInPlace $out/share/applications/caido.desktop \
> -      --replace 'Exec=AppRun' 'Exec=${pname}'

Why this has been removed?
