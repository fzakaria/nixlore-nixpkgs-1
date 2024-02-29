From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `programs.ddcutil` should set up a working `ddcutil`
Date: Thu, 29 Feb 2024 20:02:59 +0000
Message-ID: <292049.c1971867146@nixpkgs.nixlore.dev>
In-Reply-To: <292049@nixpkgs.nixlore.dev>
References: <292049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292049#issuecomment-1971867146
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > OK, then that's what programs.ddcutil.enable should do.
> 
> It doesn't justify an ad-hoc option, IMHO: ddcutil is not the only program that wants i2c access and it doesn't require any other particular setup.

Any program which requires i2c access should have such a switch, since it's not done as part of package install. But that's another issue.
 
> > The point is that neither of these are obvious, so they should be behind a simple switch.
> 
> I don't like the idea of options just for the sake of explaining other options: this is what the manual is for.

It's not for explaining anything, it's a convenience since discovering the need for i2c is non-obvious.
