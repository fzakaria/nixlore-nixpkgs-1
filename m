From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to resolve formatting-related conflicts
Date: Sat, 05 Apr 2025 00:26:31 +0000
Message-ID: <395247.c2779947547@nixpkgs.nixlore.dev>
In-Reply-To: <395247@nixpkgs.nixlore.dev>
References: <395247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395247#issuecomment-2779947547
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run into this a bunch:

```
Auto-rebasing commit 374e6bcc403e02a35e07b650463c01a52b13a7c8 with command 'nix-shell --run treefmt'
Rebasing on top of the previous commit, might need to manually resolve conflicts
Successfully rebased and updated refs/heads/feat/toolchain-attrs.
Reapplying the commit on each commit of our branch
Cannot create a new backup.
A previous backup already exists in refs/original/
Force overwriting the backup with -f
```

`rm -rf .git/refs/original` fixes the issue but feels wrong
