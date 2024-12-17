From: "DataHearth" <DataHearth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-secret: 0.5.0 -> 0.5.0-unstable-09-12-2024
Date: Tue, 17 Dec 2024 17:08:40 +0000
Message-ID: <365629.rc1888906327@nixpkgs.nixlore.dev>
In-Reply-To: <365629.rc1888886966@nixpkgs.nixlore.dev>
References: <365629@nixpkgs.nixlore.dev> <365629.rc1888886966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365629#discussion_r1888906327
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-secret/package.nix b/pkgs/by-name/gi/git-secret/package.nix
> @@ -6,40 +6,49 @@
> [...]
> +  installShellFiles,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation {
>    pname = "git-secret";
> -  version = "0.5.0";
> +  version = "0.5.0-unstable-09-12-2024";

oh okay, I missed that. Updating it.
