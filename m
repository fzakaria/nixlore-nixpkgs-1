From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArchiSteamFarm: Add darwin as supported platforms
Date: Thu, 02 Nov 2023 05:25:14 +0000
Message-ID: <264691.rc1379610081@nixpkgs.nixlore.dev>
In-Reply-To: <264691.patch.ae53abaa2e1b@nixpkgs.nixlore.dev>
References: <264691@nixpkgs.nixlore.dev> <264691.patch.ae53abaa2e1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264691#discussion_r1379610081
X-GitHub-Login: SuperSandro2000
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

I don't think Unix is correct here, we should take meta.platform from dotnet.
