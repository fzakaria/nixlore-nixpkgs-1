From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.mini-*
Date: Tue, 20 Aug 2024 05:15:12 +0000
Message-ID: <331156.c2297982627@nixpkgs.nixlore.dev>
In-Reply-To: <331156@nixpkgs.nixlore.dev>
References: <331156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331156#issuecomment-2297982627
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> thanks for your help on this PR and also #331008! 

No problem!

> Is there a way to run vim-plugins-updater against a specific plugin name?

Unfortunately, not yet. I am working on a solution (tracking issue: #218584). For now, you can create your own `vim-plugin-names` file and ask the script to generate updates only for that index file (with `-I`, see `--help`). Then you can copy the output to `generated.nix` (it's probably ok if you copy it at the bottom, it will be sorted at the next global update)

> Also, when do all vim plugins get updated in general? Does it happen automatically on some schedule? Or does someone usually submit a PR that just updates all plugins?

Generally once a month, it happens by hand (probably because there may be problems with some patches) when someone notices that some plugin is outdated.
