From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdpmake: init at 1.4.1
Date: Sun, 31 Dec 2023 02:13:33 +0000
Message-ID: <276732.rc1438779791@nixpkgs.nixlore.dev>
In-Reply-To: <276732.patch.06408189a3c8@nixpkgs.nixlore.dev>
References: <276732@nixpkgs.nixlore.dev> <276732.patch.06408189a3c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276732#discussion_r1438779791
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdpmake/package.nix b/pkgs/by-name/pd/pdpmake/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/rmyorston/pdpmake";
> +    description = "Public domain POSIX make";
> +    license = licenses.publicDomain;
> +    maintainers = with maintainers; [ eownerdead ];
> +    mainProgram = "pdpmake";
> +    badPlatforms = platforms.darwin; # Requires `uimensat`

```suggestion
    platforms = platforms.all;
    badPlatforms = platforms.darwin; # Requires `uimensat`
```
