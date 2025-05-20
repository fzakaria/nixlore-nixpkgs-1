From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davis: pin to php83 because php84 broke imap
Date: Tue, 20 May 2025 17:20:16 +0000
Message-ID: <405607.rc2098500030@nixpkgs.nixlore.dev>
In-Reply-To: <405607@nixpkgs.nixlore.dev>
References: <405607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405607#discussion_r2098500030
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gpxsee/default.nix b/pkgs/applications/misc/gpxsee/default.nix
> @@ -18,13 +18,13 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "gpxsee";
> -  version = "13.40";
> +  version = "13.42";

Commit: c16ed132cbcb86ee8b0340516e68ffc4d2be325a

Is this change on purpose? What's the reasoning? Is it related to davis?
I wonder if this commit is here by mistake. (`gpxsee: GPS log file viewer and analyzer`)
