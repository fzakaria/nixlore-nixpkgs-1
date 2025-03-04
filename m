From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binwalk: add PATH wrapper
Date: Tue, 04 Mar 2025 13:54:12 +0000
Message-ID: <386768.rc1979494536@nixpkgs.nixlore.dev>
In-Reply-To: <386768.patch.6c34c2b80af6@nixpkgs.nixlore.dev>
References: <386768@nixpkgs.nixlore.dev> <386768.patch.6c34c2b80af6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386768#discussion_r1979494536
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binwalk/package.nix b/pkgs/by-name/bi/binwalk/package.nix
> @@ -110,6 +96,31 @@ rustPlatform.buildRustPackage rec {
> [...]
> +        lz4
> +        lzfse
> +        lzop
> +        sasquatch
> +        srec2bin
> +        gnutar
> +        sleuthkit
> +        unrar

I don't think it's a good idea to add unrar this way, because it disables the ability to install binwalk without unfree packages. What is the advantage of doing it like this?
