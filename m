From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nekoray: macos support
Date: Tue, 18 Jun 2024 15:51:15 +0000
Message-ID: <319825.rc1644694045@nixpkgs.nixlore.dev>
In-Reply-To: <319825.patch.f206ae9ad255@nixpkgs.nixlore.dev>
References: <319825@nixpkgs.nixlore.dev> <319825.patch.f206ae9ad255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319825#discussion_r1644694045
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nekoray/package.nix b/pkgs/by-name/ne/nekoray/package.nix
> @@ -157,6 +166,5 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.gpl3Plus;
>      mainProgram = "nekoray";
>      maintainers = with lib.maintainers; [ tomasajt ];
> -    platforms = lib.platforms.linux;

I think instead of being implicit about the platforms, we should do lib.platforms.linux ++ lib.platforms.darwin
