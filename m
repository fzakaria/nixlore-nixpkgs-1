From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blender: 4.3.2 -> 4.4.0
Date: Sat, 22 Mar 2025 09:45:26 +0000
Message-ID: <391594.rc2008735731@nixpkgs.nixlore.dev>
In-Reply-To: <391594.rc2006901097@nixpkgs.nixlore.dev>
References: <391594@nixpkgs.nixlore.dev> <391594.rc2006901097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391594#discussion_r2008735731
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
> @@ -201,6 +172,7 @@ stdenv'.mkDerivation (finalAttrs: {
>        "-DWITH_OPENIMAGEDENOISE=${if openImageDenoiseSupport then "ON" else "OFF"}"
>        "-DWITH_OPENSUBDIV=ON"
>        "-DWITH_OPENVDB=ON"
> +      "-DWITH_PIPEWIRE=OFF"

I see, with that It sure makes to wait for upstream defaulting to `ON`.
