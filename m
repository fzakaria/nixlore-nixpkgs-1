From: "basile-henry" <basile-henry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnxsim: init at 0.4.36
Date: Wed, 29 Jan 2025 16:26:28 +0000
Message-ID: <376133.c2622120426@nixpkgs.nixlore.dev>
In-Reply-To: <376133@nixpkgs.nixlore.dev>
References: <376133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376133#issuecomment-2622120426
X-GitHub-Login: basile-henry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didnt know this was possible. Are you talking about opening a PR to your branch in your fork to this PR branch of my fork?

You can cherry-pick across forks. Make sure you fetch the correct remote/branch:
```
nixpkgs on master
❯ git fetch git@github.com:acairncross/nixpkgs.git init-onnxsim
remote: Enumerating objects: 23, done.
remote: Counting objects: 100% (19/19), done.
remote: Compressing objects: 100% (7/7), done.
remote: Total 23 (delta 10), reused 16 (delta 10), pack-reused 4 (from 1)
Unpacking objects: 100% (23/23), 418.70 KiB | 957.00 KiB/s, done.
From github.com:acairncross/nixpkgs
 * branch                      init-onnxsim -> FETCH_HEAD

nixpkgs on master
❯ git cherry-pick 1741129bb834d2e9271d8cddfde407194f391729
Auto-merging pkgs/top-level/python-packages.nix
[master 77f2b03f9743] onnxsim: init at v0.4.36
 Author: Aiken Cairncross <acairncross@gmail.com>
 Date: Sun Jan 26 22:40:25 2025 +0000
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/onnxsim/default.nix
 ```
