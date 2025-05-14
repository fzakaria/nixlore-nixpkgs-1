From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: set ffmpeg path correctly
Date: Wed, 14 May 2025 07:51:18 +0000
Message-ID: <405279.rc2088303682@nixpkgs.nixlore.dev>
In-Reply-To: <405279.rc2084366963@nixpkgs.nixlore.dev>
References: <405279@nixpkgs.nixlore.dev> <405279.rc2084366963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405279#discussion_r2088303682
X-GitHub-Login: uku3lig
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

I'm not 100% sure Zipline uses ffprobe, but it's better to have it in case of.
