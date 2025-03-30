From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aider-chat: 0.75.2 -> 0.80.0
Date: Sun, 30 Mar 2025 17:26:51 +0000
Message-ID: <394651.rc2020209567@nixpkgs.nixlore.dev>
In-Reply-To: <394651.patch.506f6cf56afa@nixpkgs.nixlore.dev>
References: <394651@nixpkgs.nixlore.dev> <394651.patch.506f6cf56afa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394651#discussion_r2020209567
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aider-chat/default.nix b/pkgs/development/python-modules/aider-chat/default.nix
> @@ -9,11 +9,8 @@
> [...]
>  
>  let
> -  python3 = python312.override {
> -    self = python3;
> -    packageOverrides = _: super: { tree-sitter = super.tree-sitter_0_21; };
> -  };
> -  version = "0.75.2";
> +  python3 = python312;

Does this module still only work with python 3.12? Does it support 3.12+? Or is that restriction no longer necessary with the updates to tree sitter?
