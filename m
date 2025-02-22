From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix typos in comments
Date: Sat, 22 Feb 2025 20:49:45 +0000
Message-ID: <384334.rc1966598504@nixpkgs.nixlore.dev>
In-Reply-To: <384334.patch.5aba99242eb2@nixpkgs.nixlore.dev>
References: <384334@nixpkgs.nixlore.dev> <384334.patch.5aba99242eb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384334#discussion_r1966598504
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
> @@ -21,7 +21,7 @@
>    ffmpeg-headless,
>    freetype,
>    # By default, almost all tests fail due to the fact we use our version of
> -  # freetype. We still define use this argument to define the overriden
> +  # freetype. We still define use this argument to define the overridden

```suggestion
  # freetype. We still use this argument to define the overridden
```
