From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Mon, 19 Jan 2026 20:43:06 +0000
Message-ID: <380691.c3770065282@nixpkgs.nixlore.dev>
In-Reply-To: <380691@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#issuecomment-3770065282
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello everyone,

I just cleaned up the description; it now lists clearer pros and cons. Also, I implemented updating plugins by their ID (`vim-plugins-updater update lazy-nvim` instead of `vim-plugins-updater update 'https://github.com/folke/lazy.nvim/'`) as @khaneliman requested

And if you think the PR is massive, do note that without replacing auto-generated files, it is +295 -243 lines
