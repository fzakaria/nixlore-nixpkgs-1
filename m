From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.aw-watcher-vim: init at 2023-10-09
Date: Fri, 23 Aug 2024 07:54:27 +0000
Message-ID: <321472.c2306508992@nixpkgs.nixlore.dev>
In-Reply-To: <321472@nixpkgs.nixlore.dev>
References: <321472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321472#issuecomment-2306508992
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @tsandrini,

Please patch the plugin to use curl from nix [like here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vim/plugins/overrides.nix#L1311-L1317). Here is the line that uses curl: https://github.com/ActivityWatch/aw-watcher-vim/blob/4ba86d05a940574000c33f280fd7f6eccc284331/plugin/activitywatch.vim#L32
