From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs-macport: 29.4 -> 30.1
Date: Mon, 31 Mar 2025 02:00:07 +0000
Message-ID: <393512.rc2020332891@nixpkgs.nixlore.dev>
In-Reply-To: <393512.patch.dac423f2f6eb@nixpkgs.nixlore.dev>
References: <393512@nixpkgs.nixlore.dev> <393512.patch.dac423f2f6eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393512#discussion_r2020332891
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12847,11 +12847,10 @@ with pkgs;
>      emacs30-nox
>      emacs30-pgtk
>  
> -    emacs28-macport
> -    emacs29-macport

Aliases and release notes have to be added for deleted packages.

- doc
  - https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#release-notes
  - https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#deprecatingremoving-packages
- example: #386593
