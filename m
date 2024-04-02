From: "isiko" <isiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fprintd: skip PAM related checks as they are timing out
Date: Tue, 02 Apr 2024 14:48:33 +0000
Message-ID: <298491.c2032254573@nixpkgs.nixlore.dev>
In-Reply-To: <298491@nixpkgs.nixlore.dev>
References: <298491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298491#issuecomment-2032254573
X-GitHub-Login: isiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I somehow still get build failures, am I doing something wrong? (I'm on unstable)
> 
> May you provide the full build log? (copy to a gist)

Here you go: https://gist.github.com/isiko/37dff90fdf42a46a90537aaca73f2bfb

Edit: 
Did `nix store gc` and rebuild, now I get the following log: https://gist.github.com/isiko/02c6bb64c946342c3119e73447403162
