From: "abhisheksingh0x558" <abhisheksingh0x558@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.elpaca: init at 0-unstable-2025-01-25
Date: Sun, 26 Jan 2025 18:07:37 +0000
Message-ID: <377021.rc1929835548@nixpkgs.nixlore.dev>
In-Reply-To: <377021.rc1929835210@nixpkgs.nixlore.dev>
References: <377021@nixpkgs.nixlore.dev> <377021.rc1929835210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377021#discussion_r1929835548
X-GitHub-Login: abhisheksingh0x558
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
> @@ -11,9 +11,7 @@ lib.packagesFromDirectoryRecursive {
>  // {
>    inherit (pkgs) emacspeak;
>  
> -  codeium = callPackage ./manual-packages/codeium {
> -    inherit (pkgs) codeium;
> -  };
> +  codeium = callPackage ./manual-packages/codeium { inherit (pkgs) codeium; };

This was formatted by `nixfmt`. Should I remove this?
