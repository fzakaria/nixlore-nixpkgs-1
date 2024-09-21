From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cursor: MODULE_NOT_FOUND error
Date: Sat, 21 Sep 2024 00:32:47 +0000
Message-ID: <343229.c2364782253@nixpkgs.nixlore.dev>
In-Reply-To: <343229@nixpkgs.nixlore.dev>
References: <343229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343229#issuecomment-2364782253
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sarahec  Thanks for your reply.  

> Which Vim plugin are you using? 

I find out that my vim plugin is not installed automatically.  I manually installed it and now it works well, although the error messages reported in the issue description still exists.

I'm new to cursor and I'm telled all my extensions in vscode are ported to cursor, and some of them (such as python) did work, so I think the vim plugins is also installed but not working, but I'm wrong, I find out that there are many plugins not installed automatically, such as vim, nix and haskell plugins. I'm not sure why, and how cursor configure itself with my vscode configuration confused me, maybe that's because I have run cursor once before a year ago?

> Which desktop environment are you using (e.g. KDE, GNOME, ...)?

I'm using Plasma6 as DE, with x11 as display server.

> Could you share a copy of the configuration you imported?

I still don't know how to export my cursor configuration, and what's the relationship between my cursor configuration and my vscode configuration (a copy or a reference? ). If I'm telled how, I will be happy to paste it here if it is still useful.
