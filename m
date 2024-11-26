From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.smart-open-nvim: add ripgrep patch
Date: Tue, 26 Nov 2024 16:37:50 +0000
Message-ID: <359333.c2501358208@nixpkgs.nixlore.dev>
In-Reply-To: <359333@nixpkgs.nixlore.dev>
References: <359333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359333#issuecomment-2501358208
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is just for the plugin to see ripgrep ? 
I hope to merge https://github.com/NixOS/nixpkgs/pull/358587 sometime soon, so maybe now is a good time to stop patching the plugins (with all the problems it entails) and assume that in the future `autowrapRuntimeDeps` would be enabled by default ?
