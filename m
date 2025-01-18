From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.agitator-nvim: init at 2024-03-17
Date: Sat, 18 Jan 2025 00:42:50 +0000
Message-ID: <322762.rc1920908319@nixpkgs.nixlore.dev>
In-Reply-To: <322762.rc1920898068@nixpkgs.nixlore.dev>
References: <322762@nixpkgs.nixlore.dev> <322762.rc1920898068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322762#discussion_r1920908319
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -118,6 +118,13 @@
>  ,
>  }: self: super:
>  {
> +  agitator-nvim = super.agitator-nvim.overrideAttrs {

Yeah I used `origin/master` instead of `uplstream/master` :(

File seems to be a little out of order, but I've done my best.
