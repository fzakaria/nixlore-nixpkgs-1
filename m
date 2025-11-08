From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: disable CMAKE_COMPILE_WARNING_AS_ERROR
Date: Sat, 08 Nov 2025 02:08:47 +0000
Message-ID: <348088.rc2505973437@nixpkgs.nixlore.dev>
In-Reply-To: <348088.patch.3362fa44d790@nixpkgs.nixlore.dev>
References: <348088@nixpkgs.nixlore.dev> <348088.patch.3362fa44d790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348088#discussion_r2505973437
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
> @@ -146,6 +146,7 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    cmakeFlags = [
> +    "-DCMAKE_COMPILE_WARNING_AS_ERROR=OFF"

`--compile-no-warning-as-error` instead?
