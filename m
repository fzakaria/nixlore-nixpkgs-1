From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-of-theseus: init at 0-unstable-2023-02-13
Date: Thu, 20 Mar 2025 15:20:04 +0000
Message-ID: <391587.c2740828568@nixpkgs.nixlore.dev>
In-Reply-To: <391587@nixpkgs.nixlore.dev>
References: <391587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391587#issuecomment-2740828568
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran it locally on NixOS 

```console
> ./result/bin/git-of-theseus-analyze --help | head
usage: git-of-theseus-analyze [-h] [--cohortfm COHORTFM] [--interval INTERVAL]
                              [--ignore IGNORE] [--only ONLY]
                              [--outdir OUTDIR] [--branch BRANCH]
                              [--ignore-whitespace] [--all-filetypes]
                              [--quiet] [--procs PROCS] [--opt]
                              repo_dir

Analyze git repo

positional arguments:
```
