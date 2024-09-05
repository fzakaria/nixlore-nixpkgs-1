From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: fix advanced-git-search-nvim override
Date: Thu, 05 Sep 2024 09:22:29 +0000
Message-ID: <339742.c2331030611@nixpkgs.nixlore.dev>
In-Reply-To: <339742@nixpkgs.nixlore.dev>
References: <339742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339742#issuecomment-2331030611
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

indeed. can you add a test to prevent future regression ? 
```
    doInstallCheck = true;
    vimCommandCheck = "MinimapToggle"; # replace with a command name created by the plugin
    # nvimRequireCheck = 'lua-module'; # if it's a lua plugin
```
