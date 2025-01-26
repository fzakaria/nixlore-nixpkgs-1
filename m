From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.elpaca: init at 0-unstable-2025-01-25
Date: Sun, 26 Jan 2025 18:06:10 +0000
Message-ID: <377021.rc1929835371@nixpkgs.nixlore.dev>
In-Reply-To: <377021.patch.51d8894fbc3d@nixpkgs.nixlore.dev>
References: <377021@nixpkgs.nixlore.dev> <377021.patch.51d8894fbc3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377021#discussion_r1929835371
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
> @@ -41,6 +39,8 @@ lib.packagesFromDirectoryRecursive {
>    emacsSessionManagement = self.session-management-for-emacs;
>    rectMark = self.rect-mark;
>    sunriseCommander = self.sunrise-commander;
> +
> +  elpaca = callPackage ./manual-packages/elpaca { inherit (pkgs) git; };

Put `elpaca` between `codeium` and `lsp-bridge`.  (This suggestion does not block the merge of this PR.)
