From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: update deps to make cmake stop complaining and fix nix-update script.
Date: Tue, 24 Dec 2024 23:02:25 +0000
Message-ID: <368007.rc1896991116@nixpkgs.nixlore.dev>
In-Reply-To: <368007.rc1896980641@nixpkgs.nixlore.dev>
References: <368007@nixpkgs.nixlore.dev> <368007.rc1896980641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368007#discussion_r1896991116
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
> @@ -173,7 +201,8 @@ stdenv.mkDerivation rec {
>  
>    passthru.updateScript = gitUpdater {
>      rev-prefix = "release-";
> -    url = "https://github.com/darktable-org/darktable";
> +    odd-unstable = true;

yes, it is. So much so that there is an option for it already ;)
