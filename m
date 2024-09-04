From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.asyncssh: 2.15.0 -> 2.17.0
Date: Wed, 04 Sep 2024 10:04:06 +0000
Message-ID: <339462.c2328439479@nixpkgs.nixlore.dev>
In-Reply-To: <339462@nixpkgs.nixlore.dev>
References: <339462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339462#issuecomment-2328439479
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 339462` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- dvc-with-remotes
- dvc-with-remotes.dist
- python311Packages.dvc-ssh
- python311Packages.dvc-ssh.dist
- python311Packages.sshfs
- python311Packages.sshfs.dist
- python312Packages.dvc-ssh
- python312Packages.dvc-ssh.dist
- python312Packages.sshfs
- python312Packages.sshfs.dist

  38 packages built:

- dvc (python312Packages.dvc)
- dvc.dist (python312Packages.dvc.dist)
- home-assistant-component-tests.androidtv
- home-assistant-component-tests.asuswrt
- python311Packages.aioasuswrt
- python311Packages.aioasuswrt.dist
- python311Packages.asyncssh
- python311Packages.asyncssh.dist
- python311Packages.dvc
- python311Packages.dvc-gdrive
- python311Packages.dvc-gdrive.dist
- python311Packages.dvc-hdfs
- python311Packages.dvc-hdfs.dist
- python311Packages.dvc.dist
- python311Packages.dvclive
- python311Packages.dvclive.dist
- python311Packages.gto
- python311Packages.gto.dist
- python311Packages.scmrepo
- python311Packages.scmrepo.dist
- python311Packages.spyder
- python311Packages.spyder.dist
- python312Packages.aioasuswrt
- python312Packages.aioasuswrt.dist
- python312Packages.asyncssh
- python312Packages.asyncssh.dist
- python312Packages.dvc-gdrive
- python312Packages.dvc-gdrive.dist
- python312Packages.dvc-hdfs
- python312Packages.dvc-hdfs.dist
- python312Packages.dvclive
- python312Packages.dvclive.dist
- python312Packages.gto
- python312Packages.gto.dist
- python312Packages.scmrepo
- python312Packages.scmrepo.dist
- spyder (python312Packages.spyder)
- spyder.dist (python312Packages.spyder.dist)
