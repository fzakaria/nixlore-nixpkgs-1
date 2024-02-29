From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `programs.ddcutil` should set up a working `ddcutil`
Date: Thu, 29 Feb 2024 00:28:35 +0000
Message-ID: <292049.c1970161843@nixpkgs.nixlore.dev>
In-Reply-To: <292049@nixpkgs.nixlore.dev>
References: <292049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292049#issuecomment-1970161843
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're supposed to use `hardware.i2c.enable`. This gives local users access to all i2c devices, plus any other user in the `i2c` group.
