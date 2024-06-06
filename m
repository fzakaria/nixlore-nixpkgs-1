From: "TakWolf" <TakWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.langcodes: 3.3.0 -> 3.4.0
Date: Thu, 06 Jun 2024 10:36:20 +0000
Message-ID: <317702.c2151952815@nixpkgs.nixlore.dev>
In-Reply-To: <317702@nixpkgs.nixlore.dev>
References: <317702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317702#issuecomment-2151952815
X-GitHub-Login: TakWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> python 3.8 was dropped from nixpkgs. python 3.11 and python 3.12 are the ones built on hydra so those are the versions used in the commit messages.

I'm not quite sure about the meaning of this line:
```nix
disabled = pythonOlder "3.8";
```
If >= 3.11 is available, is this line meaningful?

Put it another way, if requires python.version < nix.python.min_version, there is no need for pythonOlder？
