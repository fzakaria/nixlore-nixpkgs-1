From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linalg: init at 2.2
Date: Thu, 17 Apr 2025 08:59:24 +0000
Message-ID: <399290.rc2048540532@nixpkgs.nixlore.dev>
In-Reply-To: <399290.patch.6c98eb583a81@nixpkgs.nixlore.dev>
References: <399290@nixpkgs.nixlore.dev> <399290.patch.6c98eb583a81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399290#discussion_r2048540532
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linalg/package.nix b/pkgs/by-name/li/linalg/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Single-header, public domain, short vector math library for C++";
> +    homepage = "https://github.com/sgorsten/linalg";
> +    license = lib.licenses.publicDomain;
> +    maintainers = [ lib.maintainers.eymeric ];

```suggestion
    maintainers = [ lib.maintainers.eymeric ];
    platforms = lib.platforms.all;
```
