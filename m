From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Meson: refactor
Date: Sun, 22 Oct 2023 01:38:04 +0000
Message-ID: <262368.rc1367820658@nixpkgs.nixlore.dev>
In-Reply-To: <262368.patch.742b981304f8@nixpkgs.nixlore.dev>
References: <262368@nixpkgs.nixlore.dev> <262368.patch.742b981304f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262368#discussion_r1367820658
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/setup-hook.sh b/pkgs/by-name/me/meson/setup-hook.sh
> @@ -1,31 +1,43 @@
> [...]
> -        --includedir=${!outputInclude}/include \
> -        --mandir=${!outputMan}/share/man --infodir=${!outputInfo}/share/info \
> -        --localedir=${!outputLib}/share/locale \
> -        -Dauto_features=${mesonAutoFeatures:-enabled} \
> -        -Dwrap_mode=${mesonWrapMode:-nodownload} \
> -        $mesonFlags"
> -
> -    mesonFlags="${crossMesonFlags+$crossMesonFlags }--buildtype=${mesonBuildType:-plain} $mesonFlags"

I am not sure if the ``}--`` was any special
