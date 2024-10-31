From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Thu, 31 Oct 2024 23:09:26 +0000
Message-ID: <352277.c2450998919@nixpkgs.nixlore.dev>
In-Reply-To: <352277@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#issuecomment-2450998919
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> haven't looked at it in details but before you spend more time on this, I just wanted to say I am skeptical about this (it pains me to be negative about someone motivated to contribute with the plugin infra resilience, which I am really excited about !). Loading the module doesn't mean the plugin works, especially if it's lazy loaded. sqlite.nvim passes the nvimRequireCheck yet it fails miserably to load sqlite.so. `nvimRequireCheck` was added as a quick & simple way bandaid until we get something better. This adds complexity without necessarily bringing much confidence whether the plugin is going to work (would be interesting to see what the `204 packages failed to build:` uncovers).
> 
 
I guess my hope wasn't for a bulletproof test, just a smoke test to see if anything obvious is wrong.
