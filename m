From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Treewide cleanup meta description
Date: Fri, 07 Jun 2024 17:10:21 +0000
Message-ID: <317959.rc1631487012@nixpkgs.nixlore.dev>
In-Reply-To: <317959.rc1631452571@nixpkgs.nixlore.dev>
References: <317959@nixpkgs.nixlore.dev> <317959.rc1631452571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317959#discussion_r1631487012
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ncpamixer/default.nix b/pkgs/applications/audio/ncpamixer/default.nix
> @@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = with lib; {
> -    description = "An ncurses mixer for PulseAudio inspired by pavucontrol";
> +    description = "Ncurses mixer for PulseAudio inspired by pavucontrol";

> Question is what is more is helpful if the description lists technologies, e.g. ncurses.

I agree that replacing ncurses here with a generic term is better. "Terminal" might be better than "Console", though?
