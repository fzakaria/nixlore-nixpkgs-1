From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimix-cursor-theme: remove
Date: Wed, 05 Mar 2025 03:44:10 +0000
Message-ID: <387165.rc1980641421@nixpkgs.nixlore.dev>
In-Reply-To: <387165.patch.3e30957ac42d@nixpkgs.nixlore.dev>
References: <387165@nixpkgs.nixlore.dev> <387165.patch.3e30957ac42d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387165#discussion_r1980641421
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1561,6 +1561,7 @@ mapAliases {
>    vim_configurable = vim-full; # Added 2022-12-04
>    vinagre = throw "'vinagre' has been removed as it has been archived upstream. Consider using 'gnome-connections' or 'remmina' instead"; # Added 2024-09-14
>    libviperfx = throw "'libviperfx' was removed as it is broken and not maintained upstream"; # Added 2024-12-16
> +  vimix-cursor-theme = throw "'vimix-cursor-theme' has been superceeded by 'vimix-cursors'"; # Added 2025-03-04

```suggestion
  vimix-cursor-theme = throw "'vimix-cursor-theme' has been superseded by 'vimix-cursors'"; # Added 2025-03-04
```
