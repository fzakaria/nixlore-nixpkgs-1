From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mergiraf: 0.2.0 -> 0.3.0
Date: Wed, 13 Nov 2024 12:21:04 +0000
Message-ID: <355653.rc1840169911@nixpkgs.nixlore.dev>
In-Reply-To: <355653.patch.ed2a1f9299cb@nixpkgs.nixlore.dev>
References: <355653@nixpkgs.nixlore.dev> <355653.patch.ed2a1f9299cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355653#discussion_r1840169911
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mergiraf/package.nix b/pkgs/by-name/me/mergiraf/package.nix
> @@ -6,36 +6,44 @@
> [...]
>  
>    cargoLock = {
>      lockFile = ./Cargo.lock;
>      outputHashes = {
> -      "tree-sitter-go-0.23.1" = "sha256-elPqkvVYs0vADOuN/umDteWP5hqcXhQAoSkqYDtTxaU=";
>        "tree-sitter-xml-0.7.0" = "sha256-RTWvOUAs3Uql9DKsP1jf9FZZHaZORE40GXd+6g6RQZw=";
> -      "tree-sitter-yaml-0.6.1" = "sha256-gS+SjOnGl/86U9VV/y1ca7naYIe7DAOvOv++jCRLTKo=";
>      };

Was the `Cargo.lock` not updated?
