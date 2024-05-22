From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gale: init at 0.4.0
Date: Wed, 22 May 2024 12:32:34 +0000
Message-ID: <313653.rc1609866981@nixpkgs.nixlore.dev>
In-Reply-To: <313653.patch.aea7d962d24e@nixpkgs.nixlore.dev>
References: <313653@nixpkgs.nixlore.dev> <313653.patch.aea7d962d24e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313653#discussion_r1609866981
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -41097,4 +41097,6 @@ with pkgs;
>    dillo = callPackage ../by-name/di/dillo/package.nix {
>      fltk = fltk13;
>    };
> +
> +  gale = callPackage ../games/gale { };

```suggestion
```

Unnecessary when placed in `pkgs/by-name`
