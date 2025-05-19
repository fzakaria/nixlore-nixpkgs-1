From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libFreeImage: init at 0-unstable-2024-11-28
Date: Mon, 19 May 2025 12:43:54 +0000
Message-ID: <408683.rc2095629686@nixpkgs.nixlore.dev>
In-Reply-To: <408683.rc2095536139@nixpkgs.nixlore.dev>
References: <408683@nixpkgs.nixlore.dev> <408683.rc2095536139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408683#discussion_r2095629686
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libFreeImage/package.nix b/pkgs/by-name/li/libFreeImage/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    if [ -f CMake/CompilerFlags.cmake ]; then
> +      sed -i 's/add_compile_options(-Werror)//g' CMake/CompilerFlags.cmake
> +      echo 'add_compile_options(-Wno-error -Wno-format -Wno-format-security -fpermissive)' >> CMake/CompilerFlags.cmake
> +    fi
> +  '';
> +
> +  meta = {
> +    description = "FreeImage is an Open Source library (Lite version)";

done
