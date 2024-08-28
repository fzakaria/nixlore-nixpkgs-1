From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sheldon: 0.7.3 -> 0.8.0
Date: Wed, 28 Aug 2024 08:14:18 +0000
Message-ID: <337869.r2265498226@nixpkgs.nixlore.dev>
In-Reply-To: <337869@nixpkgs.nixlore.dev>
References: <337869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337869#pullrequestreview-2265498226
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Binary seem to work fine:
```
splinter ~ ~> /nix/store/lg6qbcqsd1sdsd4qi50yfw8cpv0brn8w-sheldon-0.8.0/bin/sheldon lock --update
Loaded /etc/sheldon.toml
   Checked https://github.com/romkatv/zsh-defer
   Checked https://github.com/romkatv/gitstatus
   Checked https://github.com/pawel-slowik/zsh-term-title
   Checked https://github.com/trapd00r/LS_COLORS
   Checked https://github.com/zsh-users/zsh-history-substring-search
   Checked https://github.com/spwhitt/nix-zsh-completions
   Checked https://github.com/zsh-users/zsh-syntax-highlighting
   Fetched https://raw.githubusercontent.com/knu/zsh-manydots-magic/master/manydots-magic
   Fetched https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/plugins/pass/_pass
Locked ~/.local/share/sheldon/plugins.lock
splinter ~ ~> /nix/store/lg6qbcqsd1sdsd4qi50yfw8cpv0brn8w-sheldon-0.8.0/bin/sheldon -V
sheldon 0.8.0
```

Reviewed-by: seqizz <seqizz@users.noreply.github.com>
