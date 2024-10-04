From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vscode:_1.93.1_=E2=86=92_1.94.0?=
Date: Fri, 04 Oct 2024 19:41:54 +0000
Message-ID: <346478.c2394458392@nixpkgs.nixlore.dev>
In-Reply-To: <346478@nixpkgs.nixlore.dev>
References: <346478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346478#issuecomment-2394458392
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit message should be in line with `package: fixed this`.

In this case it would be, `vscode: 1.93.1 → 1.94.0`.

I'll squash merge this one which would allow changing commit message. 

To automatically run [update script](https://github.com/NixOS/nixpkgs/blob/8f55b011e05eee7343860789e904647fb73991aa/maintainers/scripts/update.nix) for a specific package (provided it has passthru.updateScript field set) you can directly run:
```
nix-shell maintainers/scripts/update.nix --argstr package vscode --argstr commit true
```

This will update the package and commit the new revision for you.
