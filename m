From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: init at 1.7.8
Date: Tue, 05 Nov 2024 18:00:14 +0000
Message-ID: <347630.rc1829793245@nixpkgs.nixlore.dev>
In-Reply-To: <347630.patch.41e54e13accb@nixpkgs.nixlore.dev>
References: <347630@nixpkgs.nixlore.dev> <347630.patch.41e54e13accb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347630#discussion_r1829793245
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1202,7 +1204,9 @@ mapAliases {
>    vimHugeX = vim-full; # Added 2022-12-04
>    vim_configurable = vim-full; # Added 2022-12-04
>    vinagre = throw "'vinagre' has been removed as it has been archived upstream. Consider using 'gnome-connections' or 'remmina' instead"; # Added 2024-09-14
> -  vinegar = throw "'vinegar' was removed due to being blocked by Roblox, rendering the package useless"; # Added 2024-08-23
> +  virtmanager = throw "'virtmanager' has been renamed to/replaced by 'virt-manager'"; # Converted to throw 2023-09-10

Why are these added? If it's because of the merge commit, please rebase instead.
