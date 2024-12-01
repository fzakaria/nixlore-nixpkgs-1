From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.importCargoLock: allow duplicated packages with git.
Date: Sun, 01 Dec 2024 11:32:13 +0000
Message-ID: <282798.c2509724672@nixpkgs.nixlore.dev>
In-Reply-To: <282798@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798#issuecomment-2509724672
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[junji-hashimoto@nixos:~/git/nixpkgs]$ git rev-parse HEAD
d89656c0118eeb1b8c09c120509c8ccbf24c1018

[junji-hashimoto@nixos:~/git/nixpkgs]$ nix-build -A tests.importCargoLock
/nix/store/n9039ggzrgjvj0la4fmdvc975wkrvnig-basic-0.1.0
/nix/store/my0qh7pv9h2lhanxab0msz3dqxya83zi-basic-dynamic-0.1.0
/nix/store/lh8nddlnvrjhh0cy5wd3ihma9xgryvw0-git-dependency-0.1.0
/nix/store/ysmbqvn94hyg2rm2j9kdbfm6y7zmcn11-git-dependency-branch-0.1.0
/nix/store/h64hdams43jm83nd85mh4h7w7k10wi6g-git-dependency-rev-0.1.0
/nix/store/i642534a2m248fsc3w6mg36xsf7irvy4-git-dependency-rev-non-workspace-nested-crate-0.1.0
/nix/store/qz7fi1c52lj0sbqlwywq2fgx86sa6sz9-git-dependency-rev-with-hash-0.1.0
/nix/store/h2j21w6vcw6c09b7b29nvfawjbw6basz-git-dependency-tag-0.1.0
/nix/store/dqqn2rd96xyy79v3ypzr7r8ry033msx7-git-dependency-workspace-inheritance-test
/nix/store/i0fz8j5js17zqimr7zv8g0iq88nh02bg-python3.12-word-count-0.13.2
/nix/store/gfcyqs4413jda9ndnyn0w8n8jwdqlkb8-v1-0.1.0
```
