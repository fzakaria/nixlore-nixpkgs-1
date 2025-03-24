From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vim*: organize
Date: Mon, 24 Mar 2025 02:57:10 +0000
Message-ID: <392471.rc2009390743@nixpkgs.nixlore.dev>
In-Reply-To: <392471.patch.06422e6363c2@nixpkgs.nixlore.dev>
References: <392471@nixpkgs.nixlore.dev> <392471.patch.06422e6363c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392471#discussion_r2009390743
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2794,18 +2758,6 @@ in
> [...]
> -  # NOTE: this overrides a luaPackages-based plugin
> -  rest-nvim = super.rest-nvim.overrideAttrs {
> -    dependencies = with self; [
> -      plenary-nvim
> -      (nvim-treesitter.withPlugins (p: [
> -        p.http
> -        p.json
> -      ]))

This feels like it might be specific to the vim plugin rather than the "base" lua package?
