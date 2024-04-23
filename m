From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_45_=E2=86=92_46?=
Date: Tue, 23 Apr 2024 02:35:21 +0000
Message-ID: <291339.c2071299937@nixpkgs.nixlore.dev>
In-Reply-To: <291339@nixpkgs.nixlore.dev>
References: <291339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291339#issuecomment-2071299937
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] The merge broke `glib` build on aarch64-darwin (and maybe more):
  ```
  Program g-ir-scanner found: NO
  
  meson.build:2553:14: ERROR: Program 'g-ir-scanner' not found or not executable
  ```
