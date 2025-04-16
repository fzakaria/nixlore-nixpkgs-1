From: "dvaerum" <dvaerum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cobang: 0.15.0 -> 1.6.1
Date: Wed, 16 Apr 2025 07:45:27 +0000
Message-ID: <389151.rc2046306705@nixpkgs.nixlore.dev>
In-Reply-To: <389151.patch.84f563167ec4@nixpkgs.nixlore.dev>
References: <389151@nixpkgs.nixlore.dev> <389151.patch.84f563167ec4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389151#discussion_r2046306705
X-GitHub-Login: dvaerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cobang/package.nix b/pkgs/by-name/co/cobang/package.nix
> @@ -1,89 +1,77 @@
> [...]
>      pillow
> -    requests
> -    single-version
> -    # Unlisted dependencies
>      pygobject3
> -    python-zbar
> -    # Needed as a gobject namespace and to fix 'Caps' object is not subscriptable
>      gst-python

For some reason, we have the package `gst-python` listed twice in `dependencies = with python3Packages;`
