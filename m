From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.jsonfly-nvim: 2024-09-30 -> 2025-06-07
Date: Thu, 12 Jun 2025 17:14:06 +0000
Message-ID: <415792.rc2143255368@nixpkgs.nixlore.dev>
In-Reply-To: <415792.patch.d8f928befe38@nixpkgs.nixlore.dev>
References: <415792@nixpkgs.nixlore.dev> <415792.patch.d8f928befe38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415792#discussion_r2143255368
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/jsonfly-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/jsonfly-nvim/default.nix

Please also remove [this line](https://github.com/NixOS/nixpkgs/blob/81d115dfbb62ad71c8e58200f13878e6535d7560/pkgs/applications/editors/vim/plugins/vim-plugin-names#L509), so the plugin would not pop up in `generated.nix` in the future
