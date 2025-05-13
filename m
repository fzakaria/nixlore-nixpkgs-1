From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop-{bin,source}: fix icon in KDE Task switcher
Date: Tue, 13 May 2025 23:40:54 +0000
Message-ID: <399903.rc2087774903@nixpkgs.nixlore.dev>
In-Reply-To: <399903.rc2051418196@nixpkgs.nixlore.dev>
References: <399903@nixpkgs.nixlore.dev> <399903.rc2051418196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399903#discussion_r2087774903
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop-bin/generic.nix b/pkgs/by-name/si/signal-desktop-bin/generic.nix
> @@ -246,6 +246,8 @@ stdenv.mkDerivation rec {
>        --replace-fail "/${bindir}/signal-desktop" ${meta.mainProgram} \
>        --replace-fail "StartupWMClass=Signal" "StartupWMClass=signal"
>  
> +    mv $out/share/applications/signal{-desktop,}.desktop

It's a bash thing and can be used with anything and is resolve before the argument is passed to bash.
