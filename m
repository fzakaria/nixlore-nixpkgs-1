From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite-vss: init at 0.1.2
Date: Mon, 30 Oct 2023 12:14:56 +0000
Message-ID: <264098.rc1376103223@nixpkgs.nixlore.dev>
In-Reply-To: <264098.rc1375500454@nixpkgs.nixlore.dev>
References: <264098@nixpkgs.nixlore.dev> <264098.rc1375500454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264098#discussion_r1376103223
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlite-vss/package.nix b/pkgs/by-name/sq/sqlite-vss/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/lib
> +
> +    cp libsqlite_vector0${stdenv.hostPlatform.extensions.staticLibrary} $out/lib
> +    cp libsqlite_vss0${stdenv.hostPlatform.extensions.staticLibrary} $out/lib
> +    cp vector0${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib
> +    cp vss0${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib
> +  '';

Thanks, updated!
