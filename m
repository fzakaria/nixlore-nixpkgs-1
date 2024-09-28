From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: 2024.8.6 -> 2024.9.27
Date: Sat, 28 Sep 2024 08:45:54 +0000
Message-ID: <345013.rc1779446151@nixpkgs.nixlore.dev>
In-Reply-To: <345013.patch.4be06021f321@nixpkgs.nixlore.dev>
References: <345013@nixpkgs.nixlore.dev> <345013.patch.4be06021f321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345013#discussion_r1779446151
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
> @@ -16,13 +16,13 @@ python3Packages.buildPythonApplication rec {
>    # The websites yt-dlp deals with are a very moving target. That means that
>    # downloads break constantly. Because of that, updates should always be backported
>    # to the latest stable release.
> -  version = "2024.8.6";
> +  version = "2024.9.27";

Do we really need the new websockets version for this update?
