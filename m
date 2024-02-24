From: "skaphi" <skaphi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages/rpi-gpio2: incompatible with gpiod
Date: Sat, 24 Feb 2024 15:56:24 +0000
Message-ID: <263759.c1962408183@nixpkgs.nixlore.dev>
In-Reply-To: <263759@nixpkgs.nixlore.dev>
References: <263759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263759#issuecomment-1962408183
X-GitHub-Login: skaphi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But I guess I could attempt the trivial fix to change out `libgpiod` to `libgpiod_1` in the package definition. That should be the correct fix right?
