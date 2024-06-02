From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpvc: 1.3 -> 1.4-unstable-2024-07-09
Date: Sun, 02 Jun 2024 17:24:57 +0000
Message-ID: <286590.rc1623586249@nixpkgs.nixlore.dev>
In-Reply-To: <286590.patch.96981e3429a2@nixpkgs.nixlore.dev>
References: <286590@nixpkgs.nixlore.dev> <286590.patch.96981e3429a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286590#discussion_r1623586249
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpvc/package.nix b/pkgs/by-name/mp/mpvc/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  preInstall = ''
> +    mkdir -p $out $doc/share/doc/
> +  '';
> +
> +  postFixup = ''
> +    # This is not ArchLinux (TM), we don't need to store licensing files...
> +    rm -r $out/share/licenses
> +    rmdir $out/share/

```suggestion
    rm -r $out/share/
```
