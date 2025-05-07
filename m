From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbeaver-bin: 25.0.2 -> 25.0.4, improve update script
Date: Wed, 07 May 2025 11:36:21 +0000
Message-ID: <404824.rc2077429509@nixpkgs.nixlore.dev>
In-Reply-To: <404824.rc2077391455@nixpkgs.nixlore.dev>
References: <404824@nixpkgs.nixlore.dev> <404824.rc2077391455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404824#discussion_r2077429509
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbeaver-bin/package.nix b/pkgs/by-name/db/dbeaver-bin/package.nix
> @@ -63,7 +63,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    preInstall = ''
>      # most directories are for different architectures, only keep what we need
>      shopt -s extglob
> -    pushd ${lib.optionalString stdenvNoCC.hostPlatform.isDarwin "Contents/Eclipse/"}plugins/com.sun.jna_5.15.0.v20240915-2000/com/sun/jna/
> +    pushd ${lib.optionalString stdenvNoCC.hostPlatform.isDarwin "Contents/Eclipse/"}plugins/com.sun.jna_5.16.0.v20241222-1200/com/sun/jna/

done. and built succeeded
