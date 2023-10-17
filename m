From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.rust-lang.rust-analyzer 2023-07-31 -> 2023-10-16
Date: Tue, 17 Oct 2023 22:51:19 +0000
Message-ID: <261703.rc1362898825@nixpkgs.nixlore.dev>
In-Reply-To: <261703.patch.a5f967b661d9@nixpkgs.nixlore.dev>
References: <261703@nixpkgs.nixlore.dev> <261703.patch.a5f967b661d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261703#discussion_r1362898825
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/default.nix b/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/default.nix
> @@ -39,9 +39,12 @@ let
> [...]
> -      jq moreutils esbuild
> +      jq
> +      moreutils
> +      esbuild
>        # Required by `keytar`, which is a dependency of `vsce`.
> -      pkg-config libsecret
> +      pkg-config
> +      libsecret

Maybe you could put these formatting changes in it's own commit, as they are not relevant to the update and clutters the diff?
