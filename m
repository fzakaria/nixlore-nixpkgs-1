From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-twig: init
Date: Fri, 29 Nov 2024 04:45:06 +0000
Message-ID: <355404.rc1862937945@nixpkgs.nixlore.dev>
In-Reply-To: <355404.patch.07ccfe68437c@nixpkgs.nixlore.dev>
References: <355404@nixpkgs.nixlore.dev> <355404.patch.07ccfe68437c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355404#discussion_r1862937945
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-twig.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-twig.json

I'm looking to add a grammar myself, sorry for interrupting on this PR but I'm confused how this file comes about. Is this meant to be hand written, or is there some sort of script I'm meant to use to generate this? Things like the timestamp make me thing the latter but the update script doesn't seem to do anything and I don't see any documentation about it. I'm also curious if we are supposed to add it to `pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix`, as I've seen done in https://github.com/NixOS/nixpkgs/pull/347752.
