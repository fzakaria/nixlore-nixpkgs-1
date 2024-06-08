From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Treewide cleanup meta description
Date: Sat, 08 Jun 2024 14:28:42 +0000
Message-ID: <317959.c2156057353@nixpkgs.nixlore.dev>
In-Reply-To: <317959@nixpkgs.nixlore.dev>
References: <317959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317959#issuecomment-2156057353
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @wolfgangwalther, that's very helpful. I'll look into this and make the appropriate changes to this PR.

That's good to know, @mweinelt, thanks! Running `./maintainers/scripts/rebuild-amount.sh --print master | head -6` on this PR branch in a pristine git worktree reports:

```
Estimating rebuild amount by counting changed Hydra jobs (parallel=unset).
   1 pkgs-lib-tests
   1 release-checks
49808 x86_64-darwin
72937 x86_64-linux
```

this differs by orders of magnitude from ofborg's and your report. 
What am I doing wrong?
