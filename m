From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_xpra_4.4.6_=E2=86=92_5.0.3?=
Date: Tue, 28 Nov 2023 21:00:15 +0000
Message-ID: <270566.c1830737443@nixpkgs.nixlore.dev>
In-Reply-To: <270566@nixpkgs.nixlore.dev>
References: <270566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270566#issuecomment-1830737443
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got a branch that would close this issue and update xpra to 5.0.3, the UI currently works as expected and a connection over SSH is possible however I've encountered an issue running `xpra start` and `xpra shadow`. The error output is similar to what can be found in some other python applications.

```
using systemd-run to wrap 'seamless' xpra server subcommand
Running scope as unit: run-r239b2f65c1ec4d0c83c6e85763601465.scope
  File "/nix/store/jvmlmr8ibpg48q28yw4fwv7dax3wj22h-xpra-5.0.3/bin/xpra", line 1
    ELF
SyntaxError: source code cannot contain null bytes
```


I'll look into patching this and see if I can push this further.
