From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/woodpecker-server: change type of environmentFile to list of paths
Date: Sat, 28 Oct 2023 10:16:45 +0000
Message-ID: <262781.c1783769662@nixpkgs.nixlore.dev>
In-Reply-To: <262781@nixpkgs.nixlore.dev>
References: <262781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262781#issuecomment-1783769662
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not quite sure where you want me to add that:
> 
> > coercedTo str (f: [ f ]) list
> 
> in the apply module option?

It's a type: see [the documentation](https://nixos.org/manual/nixos/unstable/#sec-option-types-composed).
