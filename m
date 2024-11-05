From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin{-web}: 10.10.0 -> 10.10.1
Date: Tue, 05 Nov 2024 21:29:07 +0000
Message-ID: <353836.rc1830026563@nixpkgs.nixlore.dev>
In-Reply-To: <353836.rc1830025485@nixpkgs.nixlore.dev>
References: <353836@nixpkgs.nixlore.dev> <353836.rc1830025485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353836#discussion_r1830026563
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyfin-web/package.nix b/pkgs/by-name/je/jellyfin-web/package.nix
> @@ -4,7 +4,6 @@
>    overrideSDK,
>    fetchFromGitHub,
>    buildNpmPackage,
> -  jellyfin,

Wasn't sure if that was intentional, i can add it back.
