From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `programs.ddcutil` should set up a working `ddcutil`
Date: Thu, 29 Feb 2024 12:11:50 +0000
Message-ID: <292049.c1971007568@nixpkgs.nixlore.dev>
In-Reply-To: <292049@nixpkgs.nixlore.dev>
References: <292049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292049#issuecomment-1971007568
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, then that's what programs.ddcutil.enable should do.

It doesn't justify an ad-hoc option, IMHO: ddcutil is not the only program that wants i2c access and it doesn't require any other particular setup.

> The point is that neither of these are obvious, so they should be behind a simple switch.

I don't like the idea of options just for the sake of explaining other options: this is what the manual is for.
