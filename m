From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrobuilder: 3.0 -> 3.1
Date: Thu, 24 Oct 2024 15:36:41 +0000
Message-ID: <350825.c2435628635@nixpkgs.nixlore.dev>
In-Reply-To: <350825@nixpkgs.nixlore.dev>
References: <350825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350825#issuecomment-2435628635
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: builder for '/nix/store/9ibj8l4ii6vhpcj9hrwgiv76isa4dmcr-distrobuilder-nixos-generator.drv' failed with exit code 1;
>        last 10 log lines:
>        > Running phase: patchPhase
>        > applying patch /nix/store/j6spyrs8c0988j8n0aiscpih04c6r5jn-nixos-generator.patch
>        > patching file distrobuilder/lxc.generator
>        > Hunk #1 succeeded at 21 (offset -4 lines).
>        > Hunk #2 FAILED at 35.
>        > Hunk #3 succeeded at 103 (offset 1 line).
>        > Hunk #4 FAILED at 113.
>        > Hunk #5 succeeded at 177 (offset 4 lines).
>        > Hunk #6 succeeded at 206 with fuzz 1 (offset 4 lines).
>        > 2 out of 6 hunks FAILED -- saving rejects to file distrobuilder/lxc.generator.rej
>        For full logs, run 'nix log /nix/store/9ibj8l4ii6vhpcj9hrwgiv76isa4dmcr-distrobuilder-nixos-generator.drv'.
> ```

Oops. That's totally my fault. I've added a new PR with an update to the patch which should address the issue.
