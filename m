From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] passh: remove usage of pname
Date: Tue, 03 Jun 2025 18:56:12 +0000
Message-ID: <413279.rc2124670288@nixpkgs.nixlore.dev>
In-Reply-To: <413279.rc2124507190@nixpkgs.nixlore.dev>
References: <413279@nixpkgs.nixlore.dev> <413279.rc2124507190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413279#discussion_r2124670288
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passh/package.nix b/pkgs/by-name/pa/passh/package.nix
> @@ -16,16 +16,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  meta = {
>      homepage = "https://github.com/clarkwang/passh";
>      description = "Sshpass alternative for non-interactive ssh auth";
> -    license = licenses.gpl3;
> -    maintainers = [ maintainers.lovesegfault ];
> -    mainProgram = finalAttrs.pname;
> -    platforms = platforms.unix;
> +    license = lib.licenses.gpl3Plus;

https://github.com/clarkwang/passh/blob/master/passh.c#L1-L28

   This program is free software: you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation, either version 3 of the License, or
   (at your option) any later version.
