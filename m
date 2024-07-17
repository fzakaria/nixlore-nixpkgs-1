From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.agda-input: remove
Date: Wed, 17 Jul 2024 22:10:22 +0000
Message-ID: <328016.rc1681826405@nixpkgs.nixlore.dev>
In-Reply-To: <328016.patch.08ccbb452819@nixpkgs.nixlore.dev>
References: <328016@nixpkgs.nixlore.dev> <328016.patch.08ccbb452819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328016#discussion_r1681826405
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
> @@ -122,6 +120,7 @@ in
>  }
>  ### Aliases
>  // lib.optionalAttrs pkgs.config.allowAliases {
> +  agda-input = throw "emacsPackages.adga-input in contained in emacsPackages.agda2-mode, please use that instead."; # Added 2024-07-17

```suggestion
  agda-input = throw "emacsPackages.adga-input is contained in emacsPackages.agda2-mode, please use that instead."; # Added 2024-07-17
```

Typo
