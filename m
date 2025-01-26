From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netatalk: 3.1.19 -> 4.1.1
Date: Sun, 26 Jan 2025 15:36:24 +0000
Message-ID: <375412.rc1929801782@nixpkgs.nixlore.dev>
In-Reply-To: <375412.patch.d6ac52440b52@nixpkgs.nixlore.dev>
References: <375412@nixpkgs.nixlore.dev> <375412.patch.d6ac52440b52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375412#discussion_r1929801782
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netatalk/package.nix b/pkgs/by-name/ne/netatalk/package.nix
> @@ -13,29 +13,33 @@
> [...]
> -    hash = "sha256-p0pzHwnjNNWPsWRBflgaZB+ijMP5bF99TEdLs4mVKsI=";
> +    url = "mirror://sourceforge/netatalk/netatalk/netatalk-${finalAttrs.version}.tar.xz";
> +    hash = "sha256-LI0xIkWzmotzSsmo60URC8A94wiJKOV0MQqZDTuAAkE=";
>    };
>  
> -  patches = [
> -    ./000-no-suid.patch
> -    ./001-omit-localstatedir-creation.patch

You also need to delete the files if you remove their mention here.
