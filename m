From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_libvirt-glib:_4.0.0_=E2=86=92_5.0.0?=
Date: Sun, 07 Jan 2024 06:30:25 +0000
Message-ID: <277930.c1879969759@nixpkgs.nixlore.dev>
In-Reply-To: <277930@nixpkgs.nixlore.dev>
References: <277930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277930#issuecomment-1879969759
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64-darwin still failing (says ofBorg) and it used to work: https://hydra.nixos.org/job/nixpkgs/trunk/libvirt-glib.x86_64-darwin

But it's surely better to fix at least regressions on the other platforms by merging this PR.
