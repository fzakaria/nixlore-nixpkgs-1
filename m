From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: remove hard coding path to module dir
Date: Tue, 11 Mar 2025 21:19:10 +0000
Message-ID: <387642.c2715731201@nixpkgs.nixlore.dev>
In-Reply-To: <387642@nixpkgs.nixlore.dev>
References: <387642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387642#issuecomment-2715731201
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You've written:
> 
> > Modules do not belong in /etc, they are not configuration data. Keep them in /lib in the packages.
> 
> So I found a way and moved them to `/run/current-system/sw/lib/dovecot/modules`.

I specifically stated *in the packages* so you wouldn't change the runtime path in the NixOS service! :(
