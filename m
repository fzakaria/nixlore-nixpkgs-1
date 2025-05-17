From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_z3:_4.14.1_=E2=86=92_4.15.0,_z3=5F4=5F14:_drop?=
Date: Sat, 17 May 2025 12:35:52 +0000
Message-ID: <407728.c2888364009@nixpkgs.nixlore.dev>
In-Reply-To: <407728@nixpkgs.nixlore.dev>
References: <407728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407728#issuecomment-2888364009
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Other packages usually ship only one version.

As does this one? What I mean is that when the other versions were dropped, nothing else was put in it's place, the packages are entirely gone, I just continued that pattern:

```ShellSession
(master)
$ nix-instantiate -A z3_4_13
error: attribute 'z3_4_13' in selection path 'z3_4_13' not found
       Did you mean z3_4_14?
```
