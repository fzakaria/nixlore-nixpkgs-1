From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: remove AndersonTorres from maintainership
Date: Wed, 22 Jan 2025 03:45:24 +0000
Message-ID: <375416.rc1924653733@nixpkgs.nixlore.dev>
In-Reply-To: <375416.patch.078bf9dfd631@nixpkgs.nixlore.dev>
References: <375416@nixpkgs.nixlore.dev> <375416.patch.078bf9dfd631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375416#discussion_r1924653733
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/module.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/module.nix
> @@ -34,6 +34,6 @@ rustPlatform.buildRustPackage {
>      homepage = "https://github.com/zbelial/lspce";
>      description = "LSP Client for Emacs implemented as a module using Rust";
>      license = lib.licenses.gpl3Only;
> -    maintainers = with lib.maintainers; [ AndersonTorres ];
> +    maintainers = with lib.maintainers; [ ];

There is an update script in `package.nix`.  Could you remove that?
