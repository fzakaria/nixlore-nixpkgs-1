From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lime3ds: remove; azahar: init at 2120.1
Date: Sun, 23 Mar 2025 01:32:44 +0000
Message-ID: <392184.rc2008988380@nixpkgs.nixlore.dev>
In-Reply-To: <392184.rc2008988063@nixpkgs.nixlore.dev>
References: <392184@nixpkgs.nixlore.dev> <392184.rc2008988063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392184#discussion_r2008988380
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azahar/package.nix b/pkgs/by-name/az/azahar/package.nix
> @@ -146,21 +148,15 @@ stdenv.mkDerivation (finalAttrs: {
>        libs = makeLibraryPath [ vulkan-loader ];
>      in
>      optionalString enableSdl2Frontend ''
> -      for binfile in lime3ds lime3ds-room
> +      for binfile in azahar azahar-room
>        do

Thanks, I might have deleted while removing the old QT wrapper...
