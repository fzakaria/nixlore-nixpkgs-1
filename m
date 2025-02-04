From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: move Kerberos support into a dedicated package
Date: Tue, 04 Feb 2025 09:52:04 +0000
Message-ID: <302688.c2633395824@nixpkgs.nixlore.dev>
In-Reply-To: <302688@nixpkgs.nixlore.dev>
References: <302688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302688#issuecomment-2633395824
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And what do I do with all the other programs that wrap OpenSSH, that don't have an environment variable to override it?
```
$ git grep -l '${openssh}/bin' -- pkgs/
pkgs/applications/networking/remote/x2goclient/default.nix
pkgs/applications/version-management/git/default.nix
pkgs/by-name/as/assh/package.nix
pkgs/by-name/bo/borgbackup/package.nix
pkgs/by-name/di/diskrsync/package.nix
pkgs/by-name/hs/hss/package.nix
pkgs/by-name/mo/mosh/package.nix
pkgs/by-name/ps/pssh/package.nix
pkgs/by-name/rs/rset/package.nix
pkgs/by-name/ss/ssh-ident/package.nix
pkgs/by-name/ss/sshfs-fuse/common.nix
pkgs/by-name/ti/tigervnc/package.nix
pkgs/by-name/un/unix-privesc-check/package.nix
pkgs/desktops/gnome/extensions/gsconnect/default.nix
pkgs/development/perl-modules/ham/default.nix
pkgs/development/python-modules/clustershell/default.nix
pkgs/development/python-modules/fipy/default.nix
pkgs/development/python-modules/sfepy/default.nix
```
