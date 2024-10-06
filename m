From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: make the derivation more composable
Date: Sun, 06 Oct 2024 23:00:06 +0000
Message-ID: <344541.rc1789288413@nixpkgs.nixlore.dev>
In-Reply-To: <344541.rc1789286841@nixpkgs.nixlore.dev>
References: <344541@nixpkgs.nixlore.dev> <344541.rc1789286841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344541#discussion_r1789288413
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -19,9 +23,12 @@ let
>      # should contain all args but the binary. Can be either a string or list
>      , wrapperArgs ? []
>      # a limited RC script used only to generate the manifest for remote plugins
> -    , manifestRc ? null
> +    # , manifestRc ? null

ty for spotting this, I removed it, it's generated a bit later in the wrapper.
