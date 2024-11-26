From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.smart-open-nvim: add ripgrep patch
Date: Tue, 26 Nov 2024 16:41:01 +0000
Message-ID: <359333.c2501365862@nixpkgs.nixlore.dev>
In-Reply-To: <359333@nixpkgs.nixlore.dev>
References: <359333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359333#issuecomment-2501365862
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this is just for the plugin to see ripgrep ? I hope to merge #358587 sometime soon, so maybe now is a good time to stop patching the plugins (with all the problems it entails) and assume that in the future `autowrapRuntimeDeps` would be enabled by default ?

Just looked at patch closer, thought it was patching a /bin/rg style hard coded path... it does just look like a name.
