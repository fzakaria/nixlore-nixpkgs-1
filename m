From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnop: init at 0-unstable-2022-09-04
Date: Sat, 26 Apr 2025 10:17:29 +0000
Message-ID: <393017.rc2061251582@nixpkgs.nixlore.dev>
In-Reply-To: <393017.rc2060002540@nixpkgs.nixlore.dev>
References: <393017@nixpkgs.nixlore.dev> <393017.rc2060002540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393017#discussion_r2061251582
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnop/package.nix b/pkgs/by-name/li/libnop/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +    Name: libnop
> +    Description: Header-only C++ serialization library
> +    Version: ${finalAttrs.version}
> +    Cflags: -I\$includedir
> +    EOF
> +  '';
> +

ah... looks like the package is only meant for development and has nothing in `out`. Okay, no need to split the outputs.
