From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] quickgui: 1.2.8 -> 1.2.10
Date: Mon, 12 Aug 2024 11:55:48 +0000
Message-ID: <323381.rc1713620050@nixpkgs.nixlore.dev>
In-Reply-To: <323381.patch.671664343de6@nixpkgs.nixlore.dev>
References: <323381@nixpkgs.nixlore.dev> <323381.patch.671664343de6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323381#discussion_r1713620050
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/quickgui/default.nix b/pkgs/applications/virtualization/quickgui/default.nix
> @@ -1,67 +1,58 @@
> [...]
> +      comment = "An elegant virtual machine manager for the desktop";
> +      categories = [ "Development" "System" ];
> +    })
> +  ];
> +
>    meta = with lib; {
> -    description = "Flutter frontend for quickemu";
> +    description = "An elegant virtual machine manager for the desktop";

```suggestion
    description = "Elegant virtual machine manager for the desktop";
```
