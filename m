From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pwndbg: 2022.12.19 -> 2024.02.14
Date: Sat, 06 Apr 2024 10:34:50 +0000
Message-ID: <302057.rc1554564163@nixpkgs.nixlore.dev>
In-Reply-To: <302057.patch.7711331add4a@nixpkgs.nixlore.dev>
References: <302057@nixpkgs.nixlore.dev> <302057.patch.7711331add4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302057#discussion_r1554564163
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pw/pwndbg/package.nix b/pkgs/by-name/pw/pwndbg/package.nix
> @@ -7,47 +7,43 @@
> [...]
>    ]);
> -
> -in stdenv.mkDerivation rec {
> +in
> +stdenv.mkDerivation rec {
>    pname = "pwndbg";
> -  version = "2022.12.19";
> +  version = "2024.02.14";

`lib.getVersion pwndbg`
