From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.moveline-nvim: move to separate folder
Date: Fri, 20 Dec 2024 15:42:25 +0000
Message-ID: <366713.rc1894090079@nixpkgs.nixlore.dev>
In-Reply-To: <366713.rc1893636380@nixpkgs.nixlore.dev>
References: <366713@nixpkgs.nixlore.dev> <366713.rc1893636380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366713#discussion_r1894090079
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/moveline-nvim/default.nix b/pkgs/applications/editors/vim/plugins/moveline-nvim/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    repo = "moveline.nvim";
> +    rev = "9f67f4b9e752a87eea8205f0279f261a16c733d8";
> +    sha256 = "sha256-B4t5+Q4Urx5bGm8glNpYkHhpp/rAhz+lDd2EpWFUYoY=";
> +  };
> +  moveline-lib = rustPlatform.buildRustPackage {
> +    inherit src version;
> +    pname = "moveline-lib";
> +    cargoHash = "sha256-e9QB4Rfm+tFNrLAHN/nYUQ5PiTET8knQQIQkMH3UFkU=";

Even stranger... this plugin thinks there is a Cargo.lock, I go check for the commit and it doesn't show in the list on the repo. I go to the URL for the plugin and it did have a Cargo.lock in that commit. lol
