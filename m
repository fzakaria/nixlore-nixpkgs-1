From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansel: init at unstable-2024-01-05
Date: Tue, 09 Jan 2024 13:47:20 +0000
Message-ID: <269971.rc1446108139@nixpkgs.nixlore.dev>
In-Reply-To: <269971.rc1413851294@nixpkgs.nixlore.dev>
References: <269971@nixpkgs.nixlore.dev> <269971.rc1413851294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269971#discussion_r1446108139
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22460,6 +22460,17 @@ with pkgs;
>  
>    libavif = callPackage ../development/libraries/libavif { };
>  
> +  libavif_0_11 = libavif.overrideAttrs rec {

BTW, I don't like this approach of adding a named version only for one package (if there is more, this would be fine).

Can you overwrite `libavif` only for `ansel`?
