From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] panda3ds: init at 0.8.0-unstable-2024-11-12
Date: Wed, 13 Nov 2024 23:20:33 +0000
Message-ID: <355669.rc1841312647@nixpkgs.nixlore.dev>
In-Reply-To: <355669.patch.31eae88e3634@nixpkgs.nixlore.dev>
References: <355669@nixpkgs.nixlore.dev> <355669.patch.31eae88e3634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355669#discussion_r1841312647
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/panda3ds/package.nix b/pkgs/by-name/pa/panda3ds/package.nix
> @@ -0,0 +1,199 @@
> [...]
> +    ln -s ../opt third_party/dynarmic/src/dynarmic/ir/var/empty
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    # main binary
> +    install -Dm755 /build/source/build/Alber $out/bin/Alber

The package name is "Panda3DS", could this maybe be renamed to that instead? If I installed Panda3DS, I'd expect a `panda3ds` binary or similarly named one. Why's it named Alber?
