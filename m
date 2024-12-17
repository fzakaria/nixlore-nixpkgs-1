From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-secret: 0.5.0 -> 0.5.0-unstable-09-12-2024
Date: Tue, 17 Dec 2024 16:55:00 +0000
Message-ID: <365629.rc1888886966@nixpkgs.nixlore.dev>
In-Reply-To: <365629.patch.4097e5e72677@nixpkgs.nixlore.dev>
References: <365629@nixpkgs.nixlore.dev> <365629.patch.4097e5e72677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365629#discussion_r1888886966
X-GitHub-Login: Adda0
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

According to the [guidelines](https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning), the current date in the new version should be in the reversed format `yyyy-mm-dd`.
