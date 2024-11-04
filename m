From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: 2024.10.22 -> 2024.11.4
Date: Mon, 04 Nov 2024 16:54:30 +0000
Message-ID: <353623.rc1828060781@nixpkgs.nixlore.dev>
In-Reply-To: <353623.rc1827883373@nixpkgs.nixlore.dev>
References: <353623@nixpkgs.nixlore.dev> <353623.rc1827883373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353623#discussion_r1828060781
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
> @@ -17,13 +17,13 @@ python3Packages.buildPythonApplication rec {
>    # The websites yt-dlp deals with are a very moving target. That means that
>    # downloads break constantly. Because of that, updates should always be backported
>    # to the latest stable release.
> -  version = "2024.10.22";
> +  version = "2024.11.4";

We are downloading https://pypi.org/project/yt-dlp/2024.11.4/
