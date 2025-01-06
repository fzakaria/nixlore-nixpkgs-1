From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeDesktopItem: allow configuring output directory
Date: Mon, 06 Jan 2025 00:12:25 +0000
Message-ID: <368983.rc1903378816@nixpkgs.nixlore.dev>
In-Reply-To: <368983.patch.a93fdbaa7746@nixpkgs.nixlore.dev>
References: <368983@nixpkgs.nixlore.dev> <368983.patch.a93fdbaa7746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368983#discussion_r1903378816
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-desktopitem/default.nix b/pkgs/build-support/make-desktopitem/default.nix
> @@ -1,119 +1,207 @@
> [...]
> +    implements ? [ ],
> +    keywords ? [ ],
> +    startupNotify ? null,
> +    startupWMClass ? null,
> +    url ? null,
> +    prefersNonDefaultGPU ? null,
> +    # not supported until version 1.5, which is not supported by our desktop-file-utils as of 2022-02-23
> +    # , singleMainWindow ? null

Just a nitpick, but:

```suggestion
    # singleMainWindow ? null,
```
