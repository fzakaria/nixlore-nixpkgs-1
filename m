From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/archtika: init at 1.0.1
Date: Fri, 03 Jan 2025 04:29:11 +0000
Message-ID: <365218.rc1901457901@nixpkgs.nixlore.dev>
In-Reply-To: <365218.patch.f05962d7fc11@nixpkgs.nixlore.dev>
References: <365218@nixpkgs.nixlore.dev> <365218.patch.f05962d7fc11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365218#discussion_r1901457901
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/archtika/package.nix b/pkgs/by-name/ar/archtika/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    web
> +    api
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A modern, performant and lightweight CMS";

```suggestion
    description = "Modern, performant and lightweight CMS";
```
