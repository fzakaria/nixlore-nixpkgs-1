From: "ttrei" <ttrei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.avante-nvim: Init at 2024-09-15
Date: Sun, 15 Sep 2024 20:03:49 +0000
Message-ID: <339921.rc1760311918@nixpkgs.nixlore.dev>
In-Reply-To: <339921.rc1760050056@nixpkgs.nixlore.dev>
References: <339921@nixpkgs.nixlore.dev> <339921.rc1760050056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339921#discussion_r1760311918
X-GitHub-Login: ttrei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -154,6 +154,14 @@
>      dependencies = with super; [ plenary-nvim ];
>    };
>  
> +  avante-nvim = (callPackage ./avante-nvim { }).overrideAttrs {
> +    dependencies = with self; [
> +      dressing-nvim

let's add it when it's actually required
