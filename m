From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/9]_[gnome-46]_fixup!_glib:_2.78.4_=E2=86=92_2.80.0?=
Date: Wed, 06 Mar 2024 07:58:18 +0000
Message-ID: <293682.c1980283065@nixpkgs.nixlore.dev>
In-Reply-To: <293682@nixpkgs.nixlore.dev>
References: <293682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293682#issuecomment-1980283065
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `glib.tests` - `volumemonitor` test [regressed](https://logs.ofborg.org/?key=nixos/nixpkgs.293682&attempt_id=3fa35544-39cd-4a3e-92c1-b10a1f156cde):
```
GLib-GIO-FATAL-WARNING: Error creating IO channel for /proc/self/mountinfo: No such file or directory (g-io-error-quark, 1) ERROR
```
On [community builder](https://nix-community.org/community-builder/), `glib.tests` builds fine

https://github.com/NixOS/nixpkgs/assets/20080233/22e9334e-8c3b-4e30-bd1a-e4a4f8e9a368

Any ideas @amaxine @jtojnar ?
