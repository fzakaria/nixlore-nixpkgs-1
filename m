From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncApps.recognize: 6.1.0 -> 6.1.1 and add 9.0.0 for nc31
Date: Tue, 11 Feb 2025 20:29:14 +0000
Message-ID: <379109.rc1951555888@nixpkgs.nixlore.dev>
In-Reply-To: <379109.patch.12e168a1e43c@nixpkgs.nixlore.dev>
References: <379109@nixpkgs.nixlore.dev> <379109.patch.12e168a1e43c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379109#discussion_r1951555888
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
> @@ -29,9 +34,9 @@ let
>      "28" = {
>        # Once this version is no longer supported, we can remove the getAppValue replacements below
>        # The getAppValueString stuff will need to remain
> -      version = "6.1.0";
> -      appHash = "sha256-225r2JnDOoURvLmzpmHp/QL6GDx9124/YTywbxH3/rk=";
> -      modelHash = "sha256-4mhQM/ajpwjqTb8jSbEIdtSRrWZEOaMZQXAwcfSRQ/M=";
> +      version = "6.1.1";

can't this be removed from master now that 28 is eol?
