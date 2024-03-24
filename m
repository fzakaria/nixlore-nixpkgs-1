From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: package set for standalone manpages
Date: Sun, 24 Mar 2024 20:37:28 +0000
Message-ID: <298727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298727
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

currently, most of sections 2-7 are pretty barren, and a lot of basic info easily accessible on most linux distros is completely unavailable (eg. `man ascii`, libc manpages).

i propose a `manPages` package set, that would allow installing these, but also the `man` outputs of other packages.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298727
