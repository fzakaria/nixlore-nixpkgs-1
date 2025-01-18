From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-ge-bin: GE-Proton9-22 -> GE-Proton9-23
Date: Sat, 18 Jan 2025 22:20:33 +0000
Message-ID: <374867.c2600192650@nixpkgs.nixlore.dev>
In-Reply-To: <374867@nixpkgs.nixlore.dev>
References: <374867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374867#issuecomment-2600192650
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update. Build completes without errors but nixpkgs-review tool can't enter the nix-shell afterwards. Its giving this error:
```
this derivation will be built:
  /nix/store/xl57bk22fzgr7rzg5n6aick7slkzh5hg-review-shell.drv
review-shell> building '/nix/store/xl57bk22fzgr7rzg5n6aick7slkzh5hg-review-shell.drv'
review-shell> /nix/store/792f3x2jrxka2vwdmbbar3wmr84p5p40-proton-ge-bin-GE-Proton9-23: line 1: proton-ge-bin: command not found
error: builder for '/nix/store/xl57bk22fzgr7rzg5n6aick7slkzh5hg-review-shell.drv' failed with exit code 127;
       last 1 log lines:
       > /nix/store/792f3x2jrxka2vwdmbbar3wmr84p5p40-proton-ge-bin-GE-Proton9-23: line 1: proton-ge-bin: command not found
       For full logs, run 'nix log /nix/store/xl57bk22fzgr7rzg5n6aick7slkzh5hg-review-shell.drv'.
┏━ 1 Errors:
┃ error: builder for '/nix/store/xl57bk22fzgr7rzg5n6aick7slkzh5hg-review-shell.drv' failed with exit code 127;
┃        last 1 log lines:
┃        > /nix/store/792f3x2jrxka2vwdmbbar3wmr84p5p40-proton-ge-bin-GE-Proton9-23: line 1: proton-ge-bin: command not found
┃        For full logs, run 'nix log /nix/store/xl57bk22fzgr7rzg5n6aick7slkzh5hg-review-shell.drv'.
┣━ Dependency Graph:
┃ ⚠ review-shell failed with exit code 127 after ⏱ 0s
┣━━━
┗━ ∑ ⚠ Exited after 1 build failures at 01:14:46 after 0s
```

I dont know if its relevant or not but i thought i should mention it.
