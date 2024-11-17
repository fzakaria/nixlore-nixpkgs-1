From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.tree-sitter-orgmode: init at 1.3.2-1, luaPackages.orgmode: init at 0.3.61-1
Date: Sun, 17 Nov 2024 00:29:30 +0000
Message-ID: <356517.rc1845264472@nixpkgs.nixlore.dev>
In-Reply-To: <356517.rc1845264435@nixpkgs.nixlore.dev>
References: <356517@nixpkgs.nixlore.dev> <356517.rc1845264435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356517#discussion_r1845264472
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
> @@ -120,6 +120,7 @@ nlua,,,,,,teto
>  nui.nvim,,,,,,mrcjkb
>  nvim-cmp,https://raw.githubusercontent.com/hrsh7th/nvim-cmp/main/nvim-cmp-scm-1.rockspec,,,,,
>  nvim-nio,,,,,,mrcjkb
> +orgmode,,,https://luarocks.org/dev,,,

To keep parity with the existing vimPlugin and not cause a breaking change. The current vimPlugin was 2024-11-05 https://github.com/NixOS/nixpkgs/pull/356517/files#diff-54bef7a6c9c5497e77086f7935fbfe5c45e285f36f12f15b7044f42430e8e3ebL9960
