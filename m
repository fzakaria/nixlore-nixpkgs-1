From: "uttarayan21" <uttarayan21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua51Packages.rest-nvim: 0.2-1 -> 2.0.1-1
Date: Thu, 21 Mar 2024 22:13:04 +0000
Message-ID: <297505.c2013940280@nixpkgs.nixlore.dev>
In-Reply-To: <297505@nixpkgs.nixlore.dev>
References: <297505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297505#issuecomment-2013940280
X-GitHub-Login: uttarayan21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using this as well as the current `nixpkgs-unstable` versions of `rest-nvim` doesn't add the `ftdetect` and `ftplugin` it seems.  

So even if I open a .http file it doensn't get syntax highlighted unless I manually `set ft=http`  
I was previously using an old commit of rest.nvim with `vimUtils.buildVimPlugin` but that doesn't work anymore.


Edit. I'm not sure if this and `pkgs.vimPlugins.rest-nvim` are same if it works differently.
