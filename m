From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs{28,29}: remove
Date: Wed, 12 Mar 2025 11:50:15 +0000
Message-ID: <386593.rc1991314387@nixpkgs.nixlore.dev>
In-Reply-To: <386593.rc1988104519@nixpkgs.nixlore.dev>
References: <386593@nixpkgs.nixlore.dev> <386593.rc1988104519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386593#discussion_r1991314387
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -412,12 +412,19 @@ mapAliases {
>    elixir_ls = elixir-ls; # Added 2023-03-20
>  
>    # Emacs
> +  emacs28 = throw "Emacs 28 is removed due to CVEs which are fixed in Emacs 30"; # Added 2025-03-03
>    emacs28-gtk2 = throw "emacs28-gtk2 was removed because GTK2 is EOL; migrate to emacs28{,-gtk3,-nox} or to more recent versions of Emacs."; # Added 2024-09-20

```nix
  emacs28-gtk2 = throw "Emacs 28 is removed due to CVEs which are fixed in Emacs 30"; # Added 2024-09-20
```

Supposing someone did not update their system in a long heck of time, the "update to emacs29 or use other toolkit" message can be misleading.
