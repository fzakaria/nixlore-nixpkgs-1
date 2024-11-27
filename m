From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add 'autowrapRuntimeDeps' to append
Date: Wed, 27 Nov 2024 22:33:23 +0000
Message-ID: <358587.rc1861309298@nixpkgs.nixlore.dev>
In-Reply-To: <358587.rc1861306340@nixpkgs.nixlore.dev>
References: <358587@nixpkgs.nixlore.dev> <358587.rc1861306340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358587#discussion_r1861309298
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -24,6 +24,10 @@ let
>      # to work with nix.
>      # if true, the wrapper automatically appends those snippets when necessary
>      , autoconfigure ? false
> +
> +    # append to PATH runtime deps of plugins
> +    , autowrapRuntimeDeps ? false

one issue with the opt-out is that it forces us to update the doc in a way that works  with the legacy and new wrapper, which should be done but I am too lazy to do yet :'(  I would rather document the new wrapper in another PR
