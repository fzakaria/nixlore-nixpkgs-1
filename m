From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] poppler: 24.02.0 -> 25.05.0
Date: Sat, 10 May 2025 13:46:13 +0000
Message-ID: <405646.rc2083194899@nixpkgs.nixlore.dev>
In-Reply-To: <405646.rc2083111259@nixpkgs.nixlore.dev>
References: <405646@nixpkgs.nixlore.dev> <405646.rc2083111259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405646#discussion_r2083194899
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/openboard/default.nix b/pkgs/applications/graphics/openboard/default.nix
> @@ -111,43 +111,6 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  dontWrapQtApps = true;
> -
> -  postFixup = ''
> -    makeWrapper $out/opt/openboard/OpenBoard $out/bin/OpenBoard \
> -      "''${qtWrapperArgs[@]}"
> -  '';
> -
>    meta = with lib; {

Fixed.
