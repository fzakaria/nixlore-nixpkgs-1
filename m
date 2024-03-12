From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: 18.0.2 -> 18.1.0
Date: Tue, 12 Mar 2024 12:43:44 +0000
Message-ID: <295060.rc1521399867@nixpkgs.nixlore.dev>
In-Reply-To: <295060.patch.7dfe004fa4de@nixpkgs.nixlore.dev>
References: <295060@nixpkgs.nixlore.dev> <295060.patch.7dfe004fa4de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295060#discussion_r1521399867
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
> @@ -10,19 +10,19 @@
> [...]
>    };
>  
>    # TODO: unify this to one hash because updater do not support this
>    cargoHash =
>      if stdenv.isLinux
> -    then "sha256-1yGv6Tmp7QhxIu3GNyRzK1i9Ghcil30+e8gTvyeKiZs="
> +    then "sha256-LKHBXm9ZThX96JjxJb8d7cRdhWL1t/3aG3Qq1TYBC74="
>      else "sha256-+QdtQuXTk7Aw7xwelVDp/0T7FAYOnhDqSjazGemzSLw=";

```suggestion
    else "sha256-+QdtQuXTk7Aw7xwelVDp/2T7FAYOnhDqSjazGemzSLw=";
```
