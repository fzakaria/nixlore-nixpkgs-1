From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Fri, 14 Mar 2025 12:52:22 +0000
Message-ID: <380691.c2724599306@nixpkgs.nixlore.dev>
In-Reply-To: <380691@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#issuecomment-2724599306
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I (and others) are left hanging.
> 
> 
> 
> There's nothing stopping you from using the impl here before it is merged. Simply use `pull/380691/head` as your git ref. E.g. for a flake input:
> 
> 
> 
> ```nix
> 
> inputs.nixpkgs-vim-updater.url = "github:nixos/nixpkgs?ref=pull/380691/head";
> 
> ```

It isn't compatible with existing updater on the generated content.
