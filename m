From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoofdpi: 0.11.1 -> 0.12.0
Date: Sun, 08 Sep 2024 14:43:52 +0000
Message-ID: <340525.rc1749256089@nixpkgs.nixlore.dev>
In-Reply-To: <340525.patch.4175200f2c40@nixpkgs.nixlore.dev>
References: <340525@nixpkgs.nixlore.dev> <340525.patch.4175200f2c40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340525#discussion_r1749256089
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spoofdpi/package.nix b/pkgs/by-name/sp/spoofdpi/package.nix
> @@ -1,27 +1,26 @@
>  {
>    lib,
> -  stdenv,
>    fetchFromGitHub,
>    buildGoModule,
>    ...

Remove this line as well. It's additional argument and is not needed.
