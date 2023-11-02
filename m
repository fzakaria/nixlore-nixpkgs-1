From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArchiSteamFarm: Add darwin as supported platforms
Date: Thu, 02 Nov 2023 13:47:02 +0000
Message-ID: <264691.rc1380172025@nixpkgs.nixlore.dev>
In-Reply-To: <264691.rc1379610081@nixpkgs.nixlore.dev>
References: <264691@nixpkgs.nixlore.dev> <264691.rc1379610081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264691#discussion_r1380172025
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ArchiSteamFarm/default.nix b/pkgs/applications/misc/ArchiSteamFarm/default.nix
> @@ -76,7 +76,7 @@ buildDotnetModule rec {
>      description = "Application with primary purpose of idling Steam cards from multiple accounts simultaneously";
>      homepage = "https://github.com/JustArchiNET/ArchiSteamFarm";
>      license = licenses.asl20;
> -    platforms = [ "x86_64-linux" "aarch64-linux" ];
> +    platforms = platforms.unix;

Looks like the custom builder automatically defined it, so we can simply drop this line.
