From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luau-lsp: init at 1.45.0
Date: Tue, 06 May 2025 19:54:01 +0000
Message-ID: <395892.c2855775894@nixpkgs.nixlore.dev>
In-Reply-To: <395892@nixpkgs.nixlore.dev>
References: <395892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395892#issuecomment-2855775894
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please add a commit that uncomments these two lines (I mean, remove the TODO line and uncomment the second line)?

https://github.com/NixOS/nixpkgs/blob/bf9af9ce9230e1976f29a3e58a5fab00d4a55a13/pkgs/applications/editors/vim/plugins/overrides.nix#L1694-L1695

Commit name should be something like `vimPlugins.luau-lsp: add luau-lsp to runtimeDeps`
