From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: set ffmpeg path correctly
Date: Mon, 12 May 2025 10:23:04 +0000
Message-ID: <405279.rc2084366963@nixpkgs.nixlore.dev>
In-Reply-To: <405279.patch.74e53972c928@nixpkgs.nixlore.dev>
References: <405279@nixpkgs.nixlore.dev> <405279.patch.74e53972c928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405279#discussion_r2084366963
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zipline/package.nix b/pkgs/by-name/zi/zipline/package.nix
> @@ -33,7 +33,7 @@ let
>  
>    environment = {
>      NEXT_TELEMETRY_DISABLED = "1";
> -    FFMPEG_BIN = lib.getExe ffmpeg;
> +    FFMPEG_PATH = lib.getExe ffmpeg;

Looking at the readme you linked above it seems like we also have to set the `FFPROBE_PATH` environment variable
