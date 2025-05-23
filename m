From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pencil2d: init at 0.7.0
Date: Fri, 23 May 2025 08:27:49 +0000
Message-ID: <402895.rc2104093410@nixpkgs.nixlore.dev>
In-Reply-To: <402895.patch.6f5c4deba63b@nixpkgs.nixlore.dev>
References: <402895@nixpkgs.nixlore.dev> <402895.patch.6f5c4deba63b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402895#discussion_r2104093410
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pencil2d/package.nix b/pkgs/by-name/pe/pencil2d/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    qtbase
> +    qtmultimedia
> +    qtsvg
> +    qtwayland
> +  ];
> +
> +  meta = {
> +    description = "An easy, intuitive tool to make 2D hand-drawn animations";

```suggestion
    description = "Easy, intuitive tool to make 2D hand-drawn animations";
```
