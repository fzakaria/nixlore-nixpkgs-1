From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] vimPlugins.url-open: init at 2024-02-03
Date: Mon, 15 Jul 2024 10:36:15 +0000
Message-ID: <327083.c2228191465@nixpkgs.nixlore.dev>
In-Reply-To: <327083@nixpkgs.nixlore.dev>
References: <327083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327083#issuecomment-2228191465
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixpkgs-review gives me
> 
> ```
> 3 packages failed to build:
> vimPlugins.LeaderF vimPlugins.codeium-nvim vimPlugins.nvim-spectre
> ```
> 
> for spectre it's probably because the cargo hash needs updating, for the others I dont know. Maybe just revert their changes so we can merge.

Should be fixed now.
