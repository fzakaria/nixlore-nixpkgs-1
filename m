From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking Linux stable ext4 data corruption bug in kernel < 6.1.66
Date: Sun, 10 Dec 2023 15:53:01 +0000
Message-ID: <273375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273375
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently upstream stable kernels 6.1.65 (NixOS 23.11 default) and .64 have a cherry-picking bug that can create data corruption on ext4 

* https://news.ycombinator.com/item?id=38589389
* https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1057843

Probably NixOS should update to 6.1.66 (released 2 days ago) as soon as possible

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273375
