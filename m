From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanata: add support for darwin platforms
Date: Thu, 18 Jan 2024 22:57:41 +0000
Message-ID: <281437.rc1458062297@nixpkgs.nixlore.dev>
In-Reply-To: <281437.rc1458057409@nixpkgs.nixlore.dev>
References: <281437@nixpkgs.nixlore.dev> <281437.rc1458057409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281437#discussion_r1458062297
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/kanata/default.nix b/pkgs/tools/system/kanata/default.nix
> @@ -1,6 +1,8 @@
> -{ lib
> +{ stdenv
> +, lib
>  , rustPlatform
>  , fetchFromGitHub
> +, IOKit

> Consider including darwin instead.

What do you mean by that?  Is [this][1] the comment you refer to?

[1]: https://github.com/NixOS/nixpkgs/pull/281437/files#r1458023659
