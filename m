From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.consult-gh: 1.0-unstable-2024-08-11 -> 20240824.2055 (Use from MELPA)
Date: Wed, 28 Aug 2024 09:36:51 +0000
Message-ID: <337635.rc1734339838@nixpkgs.nixlore.dev>
In-Reply-To: <337635.rc1732195226@nixpkgs.nixlore.dev>
References: <337635@nixpkgs.nixlore.dev> <337635.rc1732195226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337635#discussion_r1734339838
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

Even when all three related packages are in MELPA, it is still a breaking change to replace one package with three packages.  But I am afraid nothing can be done to improve that in Nixpkgs.

In the future, to reduce breaking changes like this, should we suggest doing similar package separation for new manual packages?  Here is the MELPA [guide][1].  I do not find similar guide in the doc of GNU ELPA and NonGNU ELPA though.

[1]: https://github.com/melpa/melpa/blob/b2e8d53d3f3fbd628cb84347fe599ba531776ac1/CONTRIBUTING.org?plain=1#L160
