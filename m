From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: improve desktop support
Date: Sun, 26 May 2024 11:13:22 +0000
Message-ID: <314779.rc1615162612@nixpkgs.nixlore.dev>
In-Reply-To: <314779.patch.27f69fa93e48@nixpkgs.nixlore.dev>
References: <314779@nixpkgs.nixlore.dev> <314779.patch.27f69fa93e48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314779#discussion_r1615162612
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
> @@ -145,9 +138,28 @@ HERE
> [...]
> +
>    nativeBuildInputs = [
> -    gradle unzip makeWrapper icoutils protobuf
> -  ] ++ lib.optional stdenv.isDarwin xcbuild;
> +    gradle
> +    unzip
> +    makeBinaryWrapper
> +    copyDesktopItems

Isn't this only needed on Linux?
