From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs28-macport: remove
Date: Sun, 06 Apr 2025 19:54:08 +0000
Message-ID: <396629.rc2030247463@nixpkgs.nixlore.dev>
In-Reply-To: <396629.patch.5f3f3a755c99@nixpkgs.nixlore.dev>
References: <396629@nixpkgs.nixlore.dev> <396629.patch.5f3f3a755c99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396629#discussion_r2030247463
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -425,6 +425,7 @@ mapAliases {
>    emacs28-gtk2 = throw "emacs28-gtk2 was removed because GTK2 is EOL; migrate to emacs28{,-gtk3,-nox} or to more recent versions of Emacs."; # Added 2024-09-20
>    emacs28-gtk3 = throw "Emacs 28 is removed due to CVEs which are fixed in Emacs 30"; # Added 2025-03-03
>    emacs28-nox = throw "Emacs 28 is removed due to CVEs which are fixed in Emacs 30"; # Added 2025-03-03
> +  emacs28-macport = throw "Emacs 28 Macport is removed due to CVEs which are fixed in Emacs 30 and backported to Emacs 29"; # Added 2025-04-06

- "Emacs 29" is a bit misleading.
- Please keep these lines sorted.
