From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastfetch: 2.11.0 -> 2.11.3
Date: Sat, 04 May 2024 16:33:14 +0000
Message-ID: <309042.rc1590014845@nixpkgs.nixlore.dev>
In-Reply-To: <309042.rc1590008187@nixpkgs.nixlore.dev>
References: <309042@nixpkgs.nixlore.dev> <309042.rc1590008187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309042#discussion_r1590014845
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastfetch/package.nix b/pkgs/by-name/fa/fastfetch/package.nix
> @@ -118,6 +120,8 @@ stdenv'.mkDerivation (finalAttrs: {
>  
>    cmakeFlags = [
>      (lib.cmakeOptionType "filepath" "CMAKE_INSTALL_SYSCONFDIR" "${placeholder "out"}/etc")
> +    (lib.cmakeOptionType "filepath" "CUSTOM_PCI_IDS_PATH" "${hwdata}/share/hwdata/pci.ids")

Many thanks for the review. Have amended with the requested changes. I think that is correct now.
