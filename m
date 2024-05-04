From: "ErrorNoInternet" <ErrorNoInternet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `su` does not work in`nixos-enter`: Authentication service cannot retrieve authentication info
Date: Sat, 04 May 2024 14:38:58 +0000
Message-ID: <308285.c2094224430@nixpkgs.nixlore.dev>
In-Reply-To: <308285@nixpkgs.nixlore.dev>
References: <308285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308285#issuecomment-2094224430
X-GitHub-Login: ErrorNoInternet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and I can't rebuild my system due to this bug.

Does
```
export SUDO_USER=
nixos-rebuild boot
```
(yes, empty SUDO_USER)
do anything?
