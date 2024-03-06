From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gamescope`: `bwrap: Can't chdir to /etc/nixos/desktop: No such file or directory`
Date: Wed, 06 Mar 2024 00:11:04 +0000
Message-ID: <293339.c1979847265@nixpkgs.nixlore.dev>
In-Reply-To: <293339@nixpkgs.nixlore.dev>
References: <293339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293339#issuecomment-1979847265
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > what's PWD? are you running this command from your home dir?
> 
> Yes, from my home

There's no reason `/etc/nixos/desktop` should be involved in the error then :thinking: 

Can you post your config?
