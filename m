From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoofdpi: 0.11.1 -> 0.12.0
Date: Mon, 09 Sep 2024 07:29:22 +0000
Message-ID: <340525.rc1749717747@nixpkgs.nixlore.dev>
In-Reply-To: <340525.rc1749256089@nixpkgs.nixlore.dev>
References: <340525@nixpkgs.nixlore.dev> <340525.rc1749256089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340525#discussion_r1749717747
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

I meant [this line](https://github.com/NixOS/nixpkgs/pull/340525/files#diff-bd5f4c330dda44135d4bf09117ee5fa1253ade217107ac9b00f27d22fbfb00dcL6)

https://nix.dev/tutorials/nix-language.html#additional-attributes


this should not be a blocker anyway
