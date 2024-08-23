From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.jdb-vim: init at 2022-03-05
Date: Fri, 23 Aug 2024 07:40:07 +0000
Message-ID: <313743.c2306486691@nixpkgs.nixlore.dev>
In-Reply-To: <313743@nixpkgs.nixlore.dev>
References: <313743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313743#issuecomment-2306486691
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this plugin depends on something ([here?](https://github.com/brookhong/jdb.vim/blob/d3993dae5bbc4fd4ecb4ce5e0c0af57be7edbdf1/plugin/jdb.vim#L717)), you should patch it like [here](https://github.com/NixOS/nixpkgs/blob/fc0f323d8cf0e6b18c5844c078718eb99c5c6ecc/pkgs/applications/editors/vim/plugins/overrides.nix#L1311-L1317)
