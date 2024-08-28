From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.consult-gh: 1.0-unstable-2024-08-11 -> 20240824.2055 (Use from MELPA)
Date: Wed, 28 Aug 2024 01:47:26 +0000
Message-ID: <337635.rc1733765138@nixpkgs.nixlore.dev>
In-Reply-To: <337635.rc1732195226@nixpkgs.nixlore.dev>
References: <337635@nixpkgs.nixlore.dev> <337635.rc1732195226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337635#discussion_r1733765138
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
> @@ -15,10 +15,6 @@ lib.packagesFromDirectoryRecursive {
>      inherit (pkgs) codeium;
>    };
>  
> -  consult-gh = callPackage ./manual-packages/consult-gh {

Yes, let's wait until the package has been fully migrated.
