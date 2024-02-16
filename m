From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Fri, 16 Feb 2024 06:11:06 +0000
Message-ID: <286522.rc1491998172@nixpkgs.nixlore.dev>
In-Reply-To: <286522.patch.ea6f0162d63d@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.patch.ea6f0162d63d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1491998172
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -185,11 +185,18 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
> [...]
>  
> -# Qt / KDE
> -/pkgs/applications/kde @ttuegel
> -/pkgs/desktops/plasma-5 @ttuegel
> -/pkgs/development/libraries/kde-frameworks @ttuegel
> -/pkgs/development/libraries/qt-5 @ttuegel
> +# Qt
> +/pkgs/development/libraries/qt-5 @NixOS/qt-kde

github isn't happy about this

> Unknown owner on line 189: make sure the team @NixOS/qt-kde exists, is publicly visible, and has write access to the repository
> 
> …gs/development/libraries/qt-5 @NixOS/qt-kde
