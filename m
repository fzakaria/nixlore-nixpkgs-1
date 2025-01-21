From: "SyntaxualSugar" <SyntaxualSugar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stl-thumb: init at 0.5.0
Date: Tue, 21 Jan 2025 00:48:30 +0000
Message-ID: <370942.rc1922939140@nixpkgs.nixlore.dev>
In-Reply-To: <370942.rc1922929005@nixpkgs.nixlore.dev>
References: <370942@nixpkgs.nixlore.dev> <370942.rc1922929005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370942#discussion_r1922939140
X-GitHub-Login: SyntaxualSugar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stl-thumb/package.nix b/pkgs/by-name/st/stl-thumb/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  postFixup = ''
> +    patchelf \
> +    --add-needed ${lib.getLib xorg.libX11}/lib/libX11.so \
> +    --add-needed ${lib.getLib wayland}/lib/libwayland-client.so \
> +    --add-needed ${lib.getLib libGL}/lib/libEGL.so \
> +    $out/bin/stl-thumb
> +  '';
> +

Sorry, can you explain what you mean by this?
