From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Mon, 17 Feb 2025 08:53:05 +0000
Message-ID: <380691.c2662442736@nixpkgs.nixlore.dev>
In-Reply-To: <380691@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#issuecomment-2662442736
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure I understand this response. I don't think that' what the fix should entail? We could be looking up a plugin by name and getting the metadata necessary to update it to pass to the script, no?

Sorry, I thought about another feature I wanted to add. Currently, in `vim-plugins-updater add <plugin>` and `vim-plugins-updater update <plugin>` get parsed by the same function, this is why we lose functionality. I could allow both `https://github.com/<plugin>` and `<plugin>`, but that would be tricky to parse
