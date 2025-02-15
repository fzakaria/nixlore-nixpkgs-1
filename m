From: "quasipedia" <quasipedia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tide configure not present in $PATH
Date: Sat, 15 Feb 2025 14:17:39 +0000
Message-ID: <284624.c2660943689@nixpkgs.nixlore.dev>
In-Reply-To: <284624@nixpkgs.nixlore.dev>
References: <284624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284624#issuecomment-2660943689
X-GitHub-Login: quasipedia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't really understood how the plugin manager for nixos/fish works, but I wonder if [this](https://github.com/NixOS/nixpkgs/blob/88a55dffa4d44d294c74c298daf75824dc0aafb5/pkgs/shells/fish/plugins/tide.nix#L22) is the command that - theoretically - should install (link?) among other the `configure` functions/tide/configure into  the `.config` [directory](https://github.com/IlanCosman/tide/tree/main/functions/tide/configure).
