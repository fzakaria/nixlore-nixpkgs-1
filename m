From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keyviz: init at 2.0.0a2
Date: Wed, 28 Aug 2024 16:06:29 +0000
Message-ID: <331290.rc1734952932@nixpkgs.nixlore.dev>
In-Reply-To: <331290.patch.3a3b1749022f@nixpkgs.nixlore.dev>
References: <331290@nixpkgs.nixlore.dev> <331290.patch.3a3b1749022f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331290#discussion_r1734952932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keyviz/package.nix b/pkgs/by-name/ke/keyviz/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +      genericName = pname;
> +      comment = meta.description;
> +      categories = [ "Utility" ];
> +    })
> +  ];
> +
> +  meta = {
> +    description = "Keyviz is a free and open-source tool to visualize your keystrokes ⌨️  and 🖱️ mouse actions in real-time";

```suggestion
    description = "Tool to visualize your keystrokes and mouse actions in real-time";
```
we try to avoid the package name in the description as they are usually right next to each other. also rendering emojis is hit or miss so we avoid them
