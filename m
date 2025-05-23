From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aseprite: 1.3.7 -> 1.3.13
Date: Fri, 23 May 2025 07:53:49 +0000
Message-ID: <377614.rc2104031800@nixpkgs.nixlore.dev>
In-Reply-To: <377614.patch.415318fedf90@nixpkgs.nixlore.dev>
References: <377614@nixpkgs.nixlore.dev> <377614.patch.415318fedf90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377614#discussion_r2104031800
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/aseprite/package.nix b/pkgs/by-name/as/aseprite/package.nix
> @@ -116,15 +119,16 @@ clangStdenv.mkDerivation (finalAttrs: {
>      "-DUSE_SHARED_LIBPNG=ON"
>      "-DUSE_SHARED_LIBWEBP=ON"
>      "-DUSE_SHARED_PIXMAN=ON"
> -    "-DUSE_SHARED_TINYXML=ON"
> +    #"-DUSE_SHARED_TINYXML=ON"

Have you forgotten to remove this completely?
