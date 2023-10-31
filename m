From: "Endle" <Endle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArchiSteamFarm: Add darwin as supported platforms
Date: Tue, 31 Oct 2023 23:44:24 +0000
Message-ID: <264691.rc1378262709@nixpkgs.nixlore.dev>
In-Reply-To: <264691.rc1378259372@nixpkgs.nixlore.dev>
References: <264691@nixpkgs.nixlore.dev> <264691.rc1378259372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264691#discussion_r1378262709
X-GitHub-Login: Endle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ArchiSteamFarm/default.nix b/pkgs/applications/misc/ArchiSteamFarm/default.nix
> @@ -76,7 +76,7 @@ buildDotnetModule rec {
>      description = "Application with primary purpose of idling Steam cards from multiple accounts simultaneously";
>      homepage = "https://github.com/JustArchiNET/ArchiSteamFarm";
>      license = licenses.asl20;
> -    platforms = [ "x86_64-linux" "aarch64-linux" ];
> +    platforms = [ "x86_64-linux" "aarch64-linux" "x86_84-darwin" "aarch64-darwin" ];

Thank you for catching it. I've set it to platforms.unix
