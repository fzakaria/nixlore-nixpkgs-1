From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collada2gltf: init at 2.1.5
Date: Fri, 25 Oct 2024 07:51:55 +0000
Message-ID: <272318.rc1816176079@nixpkgs.nixlore.dev>
In-Reply-To: <272318.patch.22abaaf24e91@nixpkgs.nixlore.dev>
References: <272318@nixpkgs.nixlore.dev> <272318.patch.22abaaf24e91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272318#discussion_r1816176079
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/collada2gltf/package.nix b/pkgs/by-name/co/collada2gltf/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    cp COLLADA2GLTF-bin $out/bin/COLLADA2GLTF
> +
> +    runHook postInstall
> +  '';
> +
> +  nativeBuildInputs = [
> +    cmake
> +    ninja

Ninja isn't a must here.
