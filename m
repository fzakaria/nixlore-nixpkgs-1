From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.cord-nvim: init at 2024-07-19
Date: Sat, 20 Jul 2024 22:01:52 +0000
Message-ID: <319576.rc1685542407@nixpkgs.nixlore.dev>
In-Reply-To: <319576.patch.0a6d5bcaa842@nixpkgs.nixlore.dev>
References: <319576@nixpkgs.nixlore.dev> <319576.patch.0a6d5bcaa842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319576#discussion_r1685542407
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -545,6 +545,59 @@
>      patches = [ ./patches/coq_nvim/emulate-venv.patch ];
>    };
>  
> +  cord-nvim =
> +    let
> +      version = "2024-07-19";
> +      src = fetchFromGitHub {
> +      owner = "vyfor";

I think that the indentation of the entire snippet is off.
