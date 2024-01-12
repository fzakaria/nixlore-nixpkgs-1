From: "malt3" <malt3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkosi: 19 -> 20.1
Date: Fri, 12 Jan 2024 09:03:30 +0000
Message-ID: <279866.c1888696687@nixpkgs.nixlore.dev>
In-Reply-To: <279866@nixpkgs.nixlore.dev>
References: <279866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279866#issuecomment-1888696687
X-GitHub-Login: malt3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I needed at least the following packages in propagatedBuildInputs:  

```
bash # sh and bash for sandboxed scripts
coreutils # cp, rm, mkdir, chmod, chown, chgrp, ln, readlink, stat, ...
btrfs-progs # btrfs subvolumes
```
