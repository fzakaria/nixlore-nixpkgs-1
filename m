From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop-{bin,source}: fix icon in KDE Task switcher
Date: Sat, 19 Apr 2025 07:16:56 +0000
Message-ID: <399903.rc2051418196@nixpkgs.nixlore.dev>
In-Reply-To: <399903.patch.badd645f39f6@nixpkgs.nixlore.dev>
References: <399903@nixpkgs.nixlore.dev> <399903.patch.badd645f39f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399903#discussion_r2051418196
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop-bin/generic.nix b/pkgs/by-name/si/signal-desktop-bin/generic.nix
> @@ -246,6 +246,8 @@ stdenv.mkDerivation rec {
>        --replace-fail "/${bindir}/signal-desktop" ${meta.mainProgram} \
>        --replace-fail "StartupWMClass=Signal" "StartupWMClass=signal"
>  
> +    mv $out/share/applications/signal{-desktop,}.desktop

I am not aware of this notation yet !
