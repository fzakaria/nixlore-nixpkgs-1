From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] replace `libtiff_4_5` with `libtiff_and_tools`, update `hylafaxplus`
Date: Sat, 20 Apr 2024 09:14:21 +0000
Message-ID: <298561.rc1573219365@nixpkgs.nixlore.dev>
In-Reply-To: <298561.rc1572642975@nixpkgs.nixlore.dev>
References: <298561@nixpkgs.nixlore.dev> <298561.rc1572642975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298561#discussion_r1573219365
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtiff/libtiff_t.nix b/pkgs/development/libraries/libtiff/libtiff_t.nix
> @@ -0,0 +1,73 @@
> [...]
> +, zlib
> +}:
> +
> +# This is a fork created by the hylafaxplus developer to
> +# restore tools dropped by original libtiff in version 4.6.0.
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "libtiff";

You're right, ease of debugging is more important than an official package name.

Branches updated (and rebased again).
