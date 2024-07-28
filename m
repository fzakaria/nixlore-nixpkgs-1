From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: simplify manualPackages with packagesFromDirectoryRecursive
Date: Sun, 28 Jul 2024 15:43:16 +0000
Message-ID: <330632.rc1694272154@nixpkgs.nixlore.dev>
In-Reply-To: <330632.rc1694266250@nixpkgs.nixlore.dev>
References: <330632@nixpkgs.nixlore.dev> <330632.rc1694266250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330632#discussion_r1694272154
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
> @@ -4,111 +4,33 @@ self:
>  let
>    inherit (self) callPackage;
>  in
> -{
> +lib.packagesFromDirectoryRecursive {

Yeah, we should also use this for python
