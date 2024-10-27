From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] q2pro: init at r3510
Date: Sun, 27 Oct 2024 20:06:17 +0000
Message-ID: <286460.rc1818172104@nixpkgs.nixlore.dev>
In-Reply-To: <286460.rc1477977880@nixpkgs.nixlore.dev>
References: <286460@nixpkgs.nixlore.dev> <286460.rc1477977880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286460#discussion_r1818172104
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/q2/q2pro/package.nix b/pkgs/by-name/q2/q2pro/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    SDL2
> +    libogg
> +    libvorbis
> +    ffmpeg
> +  ] ++ lib.optionals stdenv.isLinux [
> +    openal
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    openalSoft

no longer relevant as the author [recommends using openal-soft for all cases]:(https://github.com/skullernet/q2pro/blob/r3510/INSTALL.md)
> OpenAL sound backend requires OpenAL Soft development headers for compilation. At runtime, OpenAL library from any vendor can be used (but OpenAL Soft is strongly recommended).
