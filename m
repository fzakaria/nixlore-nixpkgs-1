From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkPythonMetaPackage: init meta package function (and psycopg2-binary)
Date: Tue, 27 Aug 2024 05:53:16 +0000
Message-ID: <337621.rc1732169946@nixpkgs.nixlore.dev>
In-Reply-To: <337621@nixpkgs.nixlore.dev>
References: <337621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337621#discussion_r1732169946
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

It seems you just pushed the wrong thing.
