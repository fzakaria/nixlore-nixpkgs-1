From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-ssh: 0.16.3 -> 0.17.0-unstable-2024-10-15
Date: Thu, 17 Oct 2024 15:58:55 +0000
Message-ID: <348857.rc1805043872@nixpkgs.nixlore.dev>
In-Reply-To: <348857.patch.64ef94693a59@nixpkgs.nixlore.dev>
References: <348857@nixpkgs.nixlore.dev> <348857.patch.64ef94693a59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348857#discussion_r1805043872
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guile-ssh/package.nix b/pkgs/by-name/gu/guile-ssh/package.nix
> @@ -12,22 +11,16 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "guile-ssh";
> -  version = "0.16.3";
> +  # XXX: using unstable to ensure proper build with libssh 0.11.1 (https://github.com/artyom-poptsov/guile-ssh/issues/42)
> +  version = "unstable-2024-10-15";

the new [convention](https://github.com/NixOS/nixpkgs/pull/280312/files) is to use `0-unstable-....` instead of `unstable-....`
