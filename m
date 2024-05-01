From: "mobsenpai" <mobsenpai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [wofi-emoji] `line 5: wtype: command not found`
Date: Wed, 01 May 2024 20:19:34 +0000
Message-ID: <308357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308357
X-GitHub-Login: mobsenpai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
wofi emoji gives error: `line 5: wtype: command not found`. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Installed wofi-emoji using nix shell nixpkgs#wofi-emoji
2. Ran wofi-emoji by typing wofi-emoji followed by pressing enter
3. Chose any option (emoji)
4. The immediate error is given `line 5: wtype: command not found`

### Expected behavior
It should not give this error and it should print the emoji in the terminal also copy it to paste it somewhere else.

### Additional context
I know that it wants `wtype` to be installed but as you can see it's a crucial part of `wofi-emoji` for it to even work properly, without it, it doesn't even copy the emoji or prints it, so basically I am saying that it should be made a dependency of `wofi-emoji` package and installed alongside it?

If I am saying something wrong or stupid. Please do correct me.

### Notify maintainers
@ymarkus 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.86, NixOS, 23.11 (Tapir), 23.11.20240417.e402c3e`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `not found`
```

---
#301907 I am sorry, I made one in the wrong format. I can't delete that now.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308357
