From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fyne: init at 2.5.0
Date: Fri, 02 Aug 2024 16:56:14 +0000
Message-ID: <303010.rc1702101590@nixpkgs.nixlore.dev>
In-Reply-To: <303010.patch.87798077cfdc@nixpkgs.nixlore.dev>
References: <303010@nixpkgs.nixlore.dev> <303010.patch.87798077cfdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303010#discussion_r1702101590
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fy/fyne/package.nix b/pkgs/by-name/fy/fyne/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +      ]
> +    ));
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://fyne.io";
> +    description = "GUI library and tools for golang";

The [project repo](https://github.com/fyne-io/fyne) describes itself as follows. Not sure if this is much of an improvement or not…
```suggestion
    description = "Cross platform GUI toolkit in Go";
```
