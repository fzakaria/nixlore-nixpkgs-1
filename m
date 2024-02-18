From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pasco: init at 20040505_1
Date: Sun, 18 Feb 2024 11:51:46 +0000
Message-ID: <289580.rc1493748358@nixpkgs.nixlore.dev>
In-Reply-To: <289580.patch.cd3a9fc59a72@nixpkgs.nixlore.dev>
References: <289580@nixpkgs.nixlore.dev> <289580.patch.cd3a9fc59a72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289580#discussion_r1493748358
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pasco/package.nix b/pkgs/by-name/pa/pasco/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "mirror://sourceforge/project/fast/Pasco/Pasco%20v${finalAttrs.version}/pasco_${finalAttrs.version}.tar.gz";
> +    hash = "sha256-o7jue+lgVxQQvFZOzJMGd1WihlD7Nb+1WaSutq9vaGg=";
> +  };
> +
> +  patches = [
> +    ./pasco.patch

```suggestion
    ./include-string.h.patch
```
patches need a comment or should be named well to not need a comment.
