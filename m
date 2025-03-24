From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vim*: organize
Date: Mon, 24 Mar 2025 21:42:25 +0000
Message-ID: <392471.rc2010965889@nixpkgs.nixlore.dev>
In-Reply-To: <392471.rc2010959824@nixpkgs.nixlore.dev>
References: <392471@nixpkgs.nixlore.dev> <392471.rc2010959824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392471#discussion_r2010965889
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vim-pony/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vim-pony/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +vimUtils.buildVimPlugin {
> +  pname = "vim-pony";
> +  version = "2018-07-27";
> +  src = fetchFromGitHub {
> +    owner = "jakwings";
> +    repo = "vim-pony";
> +    rev = "b26f01a869000b73b80dceabd725d91bfe175b75";
> +    sha256 = "0if8g94m3xmpda80byfxs649w2is9ah1k8v3028nblan73zlc8x8";

map to https://github.com/jmcomets/vim-pony/ ?
