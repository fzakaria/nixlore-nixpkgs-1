From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.yuck-vim: init at 2022-10-29
Date: Tue, 04 Feb 2025 14:23:40 +0000
Message-ID: <379072.r2593025466@nixpkgs.nixlore.dev>
In-Reply-To: <379072@nixpkgs.nixlore.dev>
References: <379072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379072#pullrequestreview-2593025466
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks like this didn't actually add the plugin and just the name entry. 

You can use the vimPluginsUpdater to add the plugin. 

ie: `nix run nixpkgs#vimPluginsUpdater add elkowar/yuck.vim`
