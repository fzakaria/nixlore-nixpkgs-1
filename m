From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asyncssh: 2.14.1 -> 2.14.2
Date: Mon, 18 Dec 2023 21:18:31 +0000
Message-ID: <275248.c1861674864@nixpkgs.nixlore.dev>
In-Reply-To: <275248@nixpkgs.nixlore.dev>
References: <275248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275248#issuecomment-1861674864
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review is successful on x86_64 Linux. I played a bit with the dependencies, it looks fine.

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  30 packages built:

- dvc (python311Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python311Packages.dvc.dist)
- python310Packages.aioasuswrt
- python310Packages.aioasuswrt.dist
- python310Packages.asyncssh
- python310Packages.asyncssh.dist
- python310Packages.dvc
- python310Packages.dvc-ssh
- python310Packages.dvc-ssh.dist
- python310Packages.dvc.dist
- python310Packages.dvclive
- python310Packages.dvclive.dist
- python310Packages.scmrepo
- python310Packages.scmrepo.dist
- python310Packages.sshfs
- python310Packages.sshfs.dist
- python311Packages.aioasuswrt
- python311Packages.aioasuswrt.dist
- python311Packages.asyncssh
- python311Packages.asyncssh.dist
- python311Packages.dvc-ssh
- python311Packages.dvc-ssh.dist
- python311Packages.dvclive
- python311Packages.dvclive.dist
- python311Packages.scmrepo
- python311Packages.scmrepo.dist
- python311Packages.sshfs
- python311Packages.sshfs.dist
