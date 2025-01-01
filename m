From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosml: pass -fpermissive to C compiler
Date: Wed, 01 Jan 2025 22:33:13 +0000
Message-ID: <370050.rc1900470523@nixpkgs.nixlore.dev>
In-Reply-To: <370050.patch.27a515f9dd89@nixpkgs.nixlore.dev>
References: <370050@nixpkgs.nixlore.dev> <370050.patch.27a515f9dd89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370050#discussion_r1900470523
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mosml/package.nix b/pkgs/by-name/mo/mosml/package.nix
> @@ -4,6 +4,7 @@
>    fetchFromGitHub,
>    gmp,
>    perl,
> +  gcc13,

you should switch from stdenv to gcc13Stdenv instead adding gcc13
