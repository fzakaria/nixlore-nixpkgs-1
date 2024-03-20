From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_45_=E2=86=92_46?=
Date: Wed, 20 Mar 2024 22:46:05 +0000
Message-ID: <291339.c2010803105@nixpkgs.nixlore.dev>
In-Reply-To: <291339@nixpkgs.nixlore.dev>
References: <291339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291339#issuecomment-2010803105
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still not quite there yet, but gnome tests build fine now! (not from the branch as is, to be clear, but my local diff is minimal to disable some tests, and I have a few additional cherrypicks)

![image](https://github.com/NixOS/nixpkgs/assets/35892750/850067b7-8595-4060-bc23-7e9b5a6f48fa)

Main blockers are resolving gjs/libshumate tests being broken, and freerdp3/gnome-remote-desktop header issues, as listed in the PR description right now.
