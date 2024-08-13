From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] compressDrv and compressDrvWeb follow up
Date: Tue, 13 Aug 2024 22:37:03 +0000
Message-ID: <332752.rc1716030003@nixpkgs.nixlore.dev>
In-Reply-To: <332752.patch.0505523e987e@nixpkgs.nixlore.dev>
References: <332752@nixpkgs.nixlore.dev> <332752.patch.0505523e987e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332752#discussion_r1716030003
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/compress-drv/default.nix b/pkgs/build-support/compress-drv/default.nix
> @@ -13,6 +13,10 @@
>  
>    : List of file extensions to compress. Example: `["txt" "svg" "xml"]`.
>  
> +  `extraFindOperands` (String)
> +
> +  : Exclude pattern. Example: `-not -iregex ".*(\/apps\/.*\/l10n\/).*"`

```suggestion
  : Extra command line parameters to pass to the [`find`](https://en.wikipedia.org/wiki/Find_(Unix)) command. This might be useful for excluding files. For example: `-not -iregex ".*(\/apps\/.*\/l10n\/).*"`
```
