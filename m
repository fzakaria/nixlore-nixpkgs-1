From: "AwesomeQubic" <AwesomeQubic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binwalk: add PATH wrapper
Date: Tue, 04 Mar 2025 16:15:47 +0000
Message-ID: <386768.rc1979780891@nixpkgs.nixlore.dev>
In-Reply-To: <386768.rc1979494536@nixpkgs.nixlore.dev>
References: <386768@nixpkgs.nixlore.dev> <386768.rc1979494536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386768#discussion_r1979780891
X-GitHub-Login: AwesomeQubic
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

isn't unrar needed for it to work anyway? It seems binwalk expects it to be present
https://github.com/ReFirmLabs/binwalk/blob/v3.1.0/src/extractors/rar.rs#L6
is there a point in making a free but broken version?
