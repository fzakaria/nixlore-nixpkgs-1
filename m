From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opensnitch runtime error due to Python package not currently in nixpkg repo
Date: Sun, 02 Feb 2025 19:41:16 +0000
Message-ID: <350923.c2629527991@nixpkgs.nixlore.dev>
In-Reply-To: <350923@nixpkgs.nixlore.dev>
References: <350923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350923#issuecomment-2629527991
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was this verified?

I just got some trouble with a package, I'm guessing that other dependencies might be necessary,
```log
Feb 02 16:29:31 potato systemd[1389]: Started Opensnitch ui.
Feb 02 16:29:32 potato opensnitch-ui[2311]: Traceback (most recent call last):
Feb 02 16:29:32 potato opensnitch-ui[2311]:   File "/nix/store/yl0g1b9g25nnyi84v34li7ly0y2f5cq2-opensnitch-ui-1.6.7/bin/.opensnitch-ui-wrapped", line 42, in <module>
Feb 02 16:29:32 potato opensnitch-ui[2311]:     from opensnitch.service import UIService
Feb 02 16:29:32 potato opensnitch-ui[2311]:   File "/nix/store/yl0g1b9g25nnyi84v34li7ly0y2f5cq2-opensnitch-ui-1.6.7/lib/python3.11/site-packages/opensnitch/service.py", line 15, in <module>
Feb 02 16:29:32 potato opensnitch-ui[2311]:     import opensnitch.proto as proto
Feb 02 16:29:32 potato opensnitch-ui[2311]:   File "/nix/store/yl0g1b9g25nnyi84v34li7ly0y2f5cq2-opensnitch-ui-1.6.7/lib/python3.11/site-packages/opensnitch/proto/__init__.py", line 19, in <module>
Feb 02 16:29:32 potato opensnitch-ui[2311]:     from packaging.version import Version
Feb 02 16:29:32 potato opensnitch-ui[2311]: ModuleNotFoundError: No module named 'packaging'
```
