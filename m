From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.tree-sitter-orgmode: init at 1.3.2-1, luaPackages.orgmode: init at 0.3.61-1
Date: Sun, 17 Nov 2024 00:28:57 +0000
Message-ID: <356517.rc1845264435@nixpkgs.nixlore.dev>
In-Reply-To: <356517.patch.ed4efc01cf4e@nixpkgs.nixlore.dev>
References: <356517@nixpkgs.nixlore.dev> <356517.patch.ed4efc01cf4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356517#discussion_r1845264435
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
> @@ -120,6 +120,7 @@ nlua,,,,,,teto
>  nui.nvim,,,,,,mrcjkb
>  nvim-cmp,https://raw.githubusercontent.com/hrsh7th/nvim-cmp/main/nvim-cmp-scm-1.rockspec,,,,,
>  nvim-nio,,,,,,mrcjkb
> +orgmode,,,https://luarocks.org/dev,,,

question: Is there a reason for using the dev version here? Afaict, orgmode has regular releases.
Granted, the last one is a few months ago, but perhaps we could suggest they use a release-please workflow for more frequent releases (they already use conventional commits).
