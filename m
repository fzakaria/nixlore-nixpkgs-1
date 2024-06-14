From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aseprite: 1.3.6 -> 1.3.7
Date: Fri, 14 Jun 2024 20:57:26 +0000
Message-ID: <317258.c2168753471@nixpkgs.nixlore.dev>
In-Reply-To: <317258@nixpkgs.nixlore.dev>
References: <317258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317258#issuecomment-2168753471
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please verify `skia-aseprite` update script execution, I suggest to run:
> 
> > nix-shell maintainers/scripts/update.nix --argstr package skia-aseprite

Reworked the script, it updates both the package and deps now, and this command works
