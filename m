From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Tue, 12 Nov 2024 09:19:11 +0000
Message-ID: <352277.rc1837746018@nixpkgs.nixlore.dev>
In-Reply-To: <352277.patch.1f3f8e2cce4b@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev> <352277.patch.1f3f8e2cce4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#discussion_r1837746018
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -156,6 +156,13 @@ in
>      nvimRequireCheck = "advanced_git_search.utils";
>    };
>  
> +  # TODO: optional dependency but required for toggleterm

We add only required dependencies, so if the require check on main module passes, we can skip specifing toggleterm
