From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.aw-watcher-vim: init at 2023-10-09
Date: Fri, 06 Dec 2024 02:00:41 +0000
Message-ID: <321472.rc1872463908@nixpkgs.nixlore.dev>
In-Reply-To: <321472.rc1871963833@nixpkgs.nixlore.dev>
References: <321472@nixpkgs.nixlore.dev> <321472.rc1871963833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321472#discussion_r1872463908
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -258,6 +258,15 @@ in
>      }
>    );
>  
> +  aw-watcher-vim = super.aw-watcher-vim.overrideAttrs {
> +    patches = [
> +      (substituteAll {
> +        src = ./patches/aw-watcher-vim/program_paths.patch;
> +        curl = lib.getExe curl;

Ignore my comment, it's not a suggestion, it's just a note. Perhaps I badly worded it
