From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.consult-gh: 1.0-unstable-2024-08-11 -> 20240824.2055 (Use from MELPA)
Date: Tue, 15 Oct 2024 04:09:34 +0000
Message-ID: <337635.rc1800421610@nixpkgs.nixlore.dev>
In-Reply-To: <337635.rc1732195226@nixpkgs.nixlore.dev>
References: <337635@nixpkgs.nixlore.dev> <337635.rc1732195226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337635#discussion_r1800421610
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
> @@ -15,10 +15,6 @@ lib.packagesFromDirectoryRecursive {
>      inherit (pkgs) codeium;
>    };
>  
> -  consult-gh = callPackage ./manual-packages/consult-gh {

https://github.com/NixOS/nixpkgs/pull/348670 replaces the manually packaged `consult-gh` with the MELPA one.
