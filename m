From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quick-serve: init at 0.2.0
Date: Sun, 19 May 2024 16:11:45 +0000
Message-ID: <304618.rc1606061686@nixpkgs.nixlore.dev>
In-Reply-To: <304618.patch.9abf7af52a35@nixpkgs.nixlore.dev>
References: <304618@nixpkgs.nixlore.dev> <304618.patch.9abf7af52a35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304618#discussion_r1606061686
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quick-serve/package.nix b/pkgs/by-name/qu/quick-serve/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +      desktopName = "Quick Serve";
> +      comment = meta.description;
> +      categories = ["Network" "Utility"];
> +    })
> +  ];
> +
> +  meta = with lib; {
> +    description = "A zero-config, multi-platform, multi-protocol standalone server for a prompt file serving";

```suggestion
    description = "Zero-config, multi-platform, multi-protocol standalone server for a prompt file serving";
```
