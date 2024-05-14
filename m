From: "frogamic" <frogamic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-dnspython
Date: Tue, 14 May 2024 02:29:05 +0000
Message-ID: <311390.c2109158453@nixpkgs.nixlore.dev>
In-Reply-To: <311390@nixpkgs.nixlore.dev>
References: <311390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311390#issuecomment-2109158453
X-GitHub-Login: frogamic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a correction to add: `libusbio` does not depend on systemd, that dependency is specific to Linux systems and is replaced with Apple libraries on Darwin. I am able to build and run `pynitrokey` from `nixos-unstable` and `nixos-23.11` on Mac without circumventing the supported systems check, however I do not get the above error.

Tested on Darwin 23.4.0, macOS 14.4.1
