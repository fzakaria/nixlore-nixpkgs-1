From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: 3.2.7 -> 3.3.0
Date: Mon, 08 Apr 2024 12:18:23 +0000
Message-ID: <302490.rc1555723318@nixpkgs.nixlore.dev>
In-Reply-To: <302490.patch.917383fe6805@nixpkgs.nixlore.dev>
References: <302490@nixpkgs.nixlore.dev> <302490.patch.917383fe6805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302490#discussion_r1555723318
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/rsync/default.nix b/pkgs/applications/networking/sync/rsync/default.nix
> @@ -20,20 +20,17 @@
> [...]
> +    hash = "sha256-c5nppnCMMtZ4pypjIZ6W8jvgviM25Q/RNISY0HBB35A=";
>    };
>  
>    nativeBuildInputs = [ perl ];
>  
>    patches = [
> -    # https://github.com/WayneD/rsync/issues/511#issuecomment-1774612577
> -    # original source: https://build.opensuse.org/package/view_file/network/rsync/rsync-fortified-strlcpy-fix.patch?expand=1&rev=3f8dd2f4a404c96c0f69176e60893714

please also delete the patch from tree, if it's not being applied anymore
