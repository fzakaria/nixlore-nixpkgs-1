From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-icons: init at unstable-2023-08-30
Date: Tue, 31 Oct 2023 14:57:10 +0000
Message-ID: <264225.rc1377727046@nixpkgs.nixlore.dev>
In-Reply-To: <264225.rc1377708746@nixpkgs.nixlore.dev>
References: <264225@nixpkgs.nixlore.dev> <264225.rc1377708746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264225#discussion_r1377727046
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-icons/package.nix b/pkgs/by-name/co/cosmic-icons/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  dontDropIconThemeCache = true;
> +
> +  meta = with lib; {
> +    description = "System76 Cosmic icon theme for Linux";
> +    homepage = "https://github.com/pop-os/cosmic-icons";
> +    license = with licenses; [
> +      cc-by-sa-40
> +      gpl3

It says quite explicitly that it is different terms for different files:

> The icon assets (any and all source .svg files or rendered .png files) are licenced under the terms of the [Creative Commons Attribution-ShareAlike 4.0 License](https://creativecommons.org/licenses/by-sa/4.0/).
> 
> Included scripts are free software licenced under the terms of the [GNU General Public License, version 3](https://www.gnu.org/licenses/gpl-3.0.txt).

But do the scripts get installed?
