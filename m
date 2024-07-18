From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_libxml2:_2.12.7_=E2=86=92_2.13.2?=
Date: Thu, 18 Jul 2024 08:37:36 +0000
Message-ID: <326637.c2235948115@nixpkgs.nixlore.dev>
In-Reply-To: <326637@nixpkgs.nixlore.dev>
References: <326637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326637#issuecomment-2235948115
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 25bc618215a72f681678bf58300f72b1a6f920c4 `libxml2: 2.12.7 → 2.13.2` broke `colord` build in `staging` as:

```
ERROR: Error in gtkdoc helper script:

ERROR: ['/nix/store/3bjl4a6x553igz8av394afjlb9r85p9z-gtk-doc-1.34.0/bin/gtkdoc-mkhtml', '--path=/build/colord-1.4.6/doc/api:/build/colord-1.4.6/build/doc/api', 'colord', '../colord-docs.xml'] failed with status 6
warning: failed to load external entity "../../../COPYING"
```
