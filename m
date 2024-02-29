From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `programs.ddcutil` should set up a working `ddcutil`
Date: Thu, 29 Feb 2024 21:09:41 +0000
Message-ID: <292049.c1971966184@nixpkgs.nixlore.dev>
In-Reply-To: <292049@nixpkgs.nixlore.dev>
References: <292049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292049#issuecomment-1971966184
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any program which requires i2c access should have such a switch, since it's not done as part of package install. But that's another issue.

By the same logic any game should have a `programs.game.enable` that does `hardware.opengl.enable = true`.

> It's not for explaining anything, it's a convenience since discovering the need for i2c is non-obvious.

I think it's on the user to understand that this program requires the i2c module and devices permissions, it's also clearly stated in the project homepage. What may be non-obvious is that setting up i2c means `hardware.i2c.enable` on NixOS, because it's not mentioned anywhere in the manual.
