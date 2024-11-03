From: "zvictor" <zvictor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: fix links to `specifications.freedesktop.org`
Date: Sun, 03 Nov 2024 16:38:47 +0000
Message-ID: <350918.rc1827019777@nixpkgs.nixlore.dev>
In-Reply-To: <350918.rc1825976976@nixpkgs.nixlore.dev>
References: <350918@nixpkgs.nixlore.dev> <350918.rc1825976976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350918#discussion_r1827019777
X-GitHub-Login: zvictor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh b/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
> @@ -37,7 +37,7 @@ convertIconTheme() {
>      local -ra scales=([1]="" [2]="@2")
>  
>      # Based loosely on the algorithm at:
> -    # https://specifications.freedesktop.org/icon-theme-spec/icon-theme-spec-latest.html#icon_lookup
> +    # https://specifications.freedesktop.org/icon-theme-spec/latest/icon_lookup

```suggestion
    # https://specifications.freedesktop.org/icon-theme-spec/latest/#icon_lookup
```
