From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansel: init at unstable-2024-01-05
Date: Mon, 04 Dec 2023 13:09:56 +0000
Message-ID: <269971.rc1413851294@nixpkgs.nixlore.dev>
In-Reply-To: <269971@nixpkgs.nixlore.dev>
References: <269971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269971#discussion_r1413851294
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22460,6 +22460,17 @@ with pkgs;
>  
>    libavif = callPackage ../development/libraries/libavif { };
>  
> +  libavif_0_11 = libavif.overrideAttrs rec {

Since you are adding this because of ansel, you should document this on the commit message.
