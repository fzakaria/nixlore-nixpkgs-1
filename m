From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] panda3ds: init at 0.8.0-unstable-2024-11-12
Date: Wed, 13 Nov 2024 23:39:52 +0000
Message-ID: <355669.rc1841325603@nixpkgs.nixlore.dev>
In-Reply-To: <355669.rc1841312647@nixpkgs.nixlore.dev>
References: <355669@nixpkgs.nixlore.dev> <355669.rc1841312647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355669#discussion_r1841325603
X-GitHub-Login: griffi-gh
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

It's basically the internal codename. 
While the project itself was renamed to Panda3DS, the name "Alber" is still (and probably will always be) used basically all over the place (The executable name, desktop file, data directory, window title, etc.) and it's kinda an inside joke...
![image](https://github.com/user-attachments/assets/27746975-d1fb-4214-a2e7-650661d3a505)
![image](https://github.com/user-attachments/assets/fd907725-ef5f-40c8-a0dd-e6389cb582e5)
