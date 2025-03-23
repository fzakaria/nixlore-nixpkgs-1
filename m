From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vim*: organize
Date: Sun, 23 Mar 2025 22:05:24 +0000
Message-ID: <392471.rc2009269145@nixpkgs.nixlore.dev>
In-Reply-To: <392471.patch.9cc633bc97d9@nixpkgs.nixlore.dev>
References: <392471@nixpkgs.nixlore.dev> <392471.patch.9cc633bc97d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392471#discussion_r2009269145
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix b/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix
> @@ -63,42 +58,3 @@ self: super:
>    in
>    lib.genAttrs nodePackageNames nodePackage2VimPackage

Same, may as well inline `nodePackage2VimPackage` given this file is now dedicated to node packages, I don't think having a binding adds any readability anymore.
