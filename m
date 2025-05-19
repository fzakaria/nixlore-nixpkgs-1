From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libFreeImage: init at 0-unstable-2024-11-28
Date: Mon, 19 May 2025 12:43:45 +0000
Message-ID: <408683.rc2095629429@nixpkgs.nixlore.dev>
In-Reply-To: <408683.rc2095529818@nixpkgs.nixlore.dev>
References: <408683@nixpkgs.nixlore.dev> <408683.rc2095529818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408683#discussion_r2095629429
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libFreeImage/package.nix b/pkgs/by-name/li/libFreeImage/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  ];
> +
> +  # Disable treating warnings as errors
> +  NIX_CFLAGS_COMPILE = "-Wno-error -Wno-format -Wno-format-security -fpermissive";
> +
> +  cmakeFlags = [
> +    "-DBUILD_SHARED_LIBS=ON"
> +    "-DCMAKE_BUILD_TYPE=Release"

done
