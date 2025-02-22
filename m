From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-backup-extractor: 20210909062443-4c55371 -> 0-unstable-2025-01-15-62310d4
Date: Sat, 22 Feb 2025 23:01:32 +0000
Message-ID: <379853.rc1966619980@nixpkgs.nixlore.dev>
In-Reply-To: <379853.rc1956724852@nixpkgs.nixlore.dev>
References: <379853@nixpkgs.nixlore.dev> <379853.rc1956724852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379853#discussion_r1966619980
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/android-backup-extractor/package.nix b/pkgs/by-name/an/android-backup-extractor/package.nix
> @@ -6,13 +6,13 @@
>    jre,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation {
>    pname = "android-backup-extractor";
> -  version = "20210909062443-4c55371";
> +  version = "unstable-2025-01-15-62310d4";

Thanks!
