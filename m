From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanopb: 0.4.6 -> 0.4.8, cross-compilation support
Date: Mon, 30 Sep 2024 14:50:26 +0000
Message-ID: <288422.c2383432142@nixpkgs.nixlore.dev>
In-Reply-To: <288422@nixpkgs.nixlore.dev>
References: <288422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288422#issuecomment-2383432142
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not able to run the nanopb generator, getting this error:
```
~/s/g/t/mech (master) nanopb_generator
Traceback (most recent call last):
  File "/nix/store/721nzxig9ybsisg28vkxaysqr2p4051r-nanopb-generator-0.4.8/bin/.nanopb_generator-wrapped", line 6, in <module>
    from nanopb_generator import *
  File "/nix/store/721nzxig9ybsisg28vkxaysqr2p4051r-nanopb-generator-0.4.8/bin/nanopb_generator.py", line 22, in <module>
    from nanopb.generator.nanopb_generator import main_cli, main_plugin
ModuleNotFoundError: No module named 'nanopb'
```
