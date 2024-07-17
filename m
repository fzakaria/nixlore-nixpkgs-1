From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spglib: fix hash
Date: Wed, 17 Jul 2024 22:41:40 +0000
Message-ID: <327727.rc1681851321@nixpkgs.nixlore.dev>
In-Reply-To: <327727.rc1679988758@nixpkgs.nixlore.dev>
References: <327727@nixpkgs.nixlore.dev> <327727.rc1679988758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327727#discussion_r1681851321
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spglib/default.nix b/pkgs/development/libraries/spglib/default.nix
> @@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
>      owner = "spglib";
>      repo = "spglib";
>      rev = "v${version}";

Thanks! That makes sense. However, that was not the problem here. I think they simply moved the tag.
