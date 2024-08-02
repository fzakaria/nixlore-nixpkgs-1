From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] processing: fix build
Date: Fri, 02 Aug 2024 01:01:01 +0000
Message-ID: <331640.rc1701057532@nixpkgs.nixlore.dev>
In-Reply-To: <331640.patch.0dbf5b7b90b8@nixpkgs.nixlore.dev>
References: <331640@nixpkgs.nixlore.dev> <331640.patch.0dbf5b7b90b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331640#discussion_r1701057532
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/processing/default.nix b/pkgs/applications/graphics/processing/default.nix
> @@ -108,7 +139,10 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "Language and IDE for electronic arts";
>      homepage = "https://processing.org";
> -    license = with licenses; [ gpl2Only lgpl21Only ];
> +    license = with licenses; [

Consider adding `sourceProvenance` here as well. Look through the tree for examples.
