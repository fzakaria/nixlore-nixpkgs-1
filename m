From: "RudiOnTheAir" <RudiOnTheAir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stereotool: init at 10.21
Date: Fri, 16 Feb 2024 17:27:54 +0000
Message-ID: <288992.rc1492781384@nixpkgs.nixlore.dev>
In-Reply-To: <288992.rc1491428546@nixpkgs.nixlore.dev>
References: <288992@nixpkgs.nixlore.dev> <288992.rc1491428546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288992#discussion_r1492781384
X-GitHub-Login: RudiOnTheAir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stereotool/package.nix b/pkgs/by-name/st/stereotool/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +
> +  buildInputs = [
> +    libX11
> +    alsa-lib
> +    bzip2
> +    zlib
> +    libXpm
> +    libgcc

Yes, that's what Tobias meant, but it doesn't seem to work without it (libgcc)

https://discourse.nixos.org/t/how-to-find-needed-librarys-for-closed-source-bin-applications/39118/57?u=rudiontheair
