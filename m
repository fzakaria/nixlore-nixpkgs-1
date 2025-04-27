From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.bitbake-vim: disable auto-updates
Date: Sun, 27 Apr 2025 13:17:25 +0000
Message-ID: <402280.rc2062626574@nixpkgs.nixlore.dev>
In-Reply-To: <402280.patch.201a8e9d386f@nixpkgs.nixlore.dev>
References: <402280@nixpkgs.nixlore.dev> <402280.patch.201a8e9d386f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402280#discussion_r2062626574
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/bitbake-vim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/bitbake-vim/default.nix
> @@ -7,6 +7,8 @@ vimUtils.buildVimPlugin rec {
>    pname = "bitbake-vim";
>    version = "2.10.4";
>  
> +  # The tags are very messy on the upstream repo. We prefer disabling automatic updates for this plugin.
> +  # nixpkgs-update: no auto update

Interesting. Never seen that. Can the comment be anywhere in the file?
