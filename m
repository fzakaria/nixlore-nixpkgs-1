From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maltego: init at 4.6.0
Date: Thu, 28 Dec 2023 20:54:31 +0000
Message-ID: <276997.c1871483208@nixpkgs.nixlore.dev>
In-Reply-To: <276997@nixpkgs.nixlore.dev>
References: <276997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276997#issuecomment-1871483208
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * maintainers: add d3vil0p3r

When I try to rename the commit related the add of me as maintainer, by `git rebase -i HEAD~20`, then detecting the interested commit, changed `pick` to `reword` and change the commit message, when I save the file I get a lot of `CONFLICT` messages like:
```
...
CONFLICT (add/add): Merge conflict in pkgs/top-level/coq-packages.nix
Auto-merging pkgs/top-level/ocaml-packages.nix
CONFLICT (add/add): Merge conflict in pkgs/top-level/ocaml-packages.nix
Auto-merging pkgs/top-level/packages-config.nix
CONFLICT (add/add): Merge conflict in pkgs/top-level/packages-config.nix
Auto-merging pkgs/top-level/python-aliases.nix
CONFLICT (add/add): Merge conflict in pkgs/top-level/python-aliases.nix
Auto-merging pkgs/top-level/python-packages.nix
CONFLICT (add/add): Merge conflict in pkgs/top-level/python-packages.nix
Auto-merging pkgs/top-level/ruby-packages.nix
CONFLICT (add/add): Merge conflict in pkgs/top-level/ruby-packages.nix
error: could not apply 7dbe085eb... Merge pull request #275449 from NickCao/opentofu
hint: Resolve all conflicts manually, mark them as resolved with
hint: "git add/rm <conflicted_files>", then run "git rebase --continue".
hint: You can instead skip this commit: run "git rebase --skip".
hint: To abort and get back to the state before "git rebase", run "git rebase --abort".
Could not apply 7dbe085eb... Merge pull request #275449 from NickCao/opentofu
```
Is there a manner to not solve these hundreds conflicts one by one?

About the second point, you mean to squash all the commits above related the "update package.nix" to only one and change the message to `maltego: init at 4.6.0`?
