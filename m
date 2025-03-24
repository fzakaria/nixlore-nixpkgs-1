From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vim*: organize
Date: Mon, 24 Mar 2025 21:40:34 +0000
Message-ID: <392471.rc2010964196@nixpkgs.nixlore.dev>
In-Reply-To: <392471.rc2010961146@nixpkgs.nixlore.dev>
References: <392471@nixpkgs.nixlore.dev> <392471.rc2010961146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392471#discussion_r2010964196
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix b/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix
> @@ -0,0 +1,59 @@
> +{
> +  lib,
> +  buildVimPlugin,
> +  nodePackages,
> +}:
> +self: super:

That's fine with me I can update them
