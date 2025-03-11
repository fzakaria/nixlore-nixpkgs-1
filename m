From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opensubdiv: Get building for windows
Date: Tue, 11 Mar 2025 01:47:36 +0000
Message-ID: <290096.rc1988239006@nixpkgs.nixlore.dev>
In-Reply-To: <290096.patch.b9adc054a8d3@nixpkgs.nixlore.dev>
References: <290096@nixpkgs.nixlore.dev> <290096.patch.b9adc054a8d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290096#discussion_r1988239006
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensubdiv/package.nix b/pkgs/by-name/op/opensubdiv/package.nix
> @@ -38,15 +38,15 @@ stdenv.mkDerivation rec {
>      [
>        cmake
>        pkg-config
> +      python3

Since this change, unlike the others, is unrelated to Windows support, it would be nice to have it in a separate commit (no need for separate PR, though) explaining it.

This does seem okay, though, there is no Python at runtime afaik.
