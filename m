From: "jinzhongjia" <jinzhongjia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma6 seems to implicitly include ibus
Date: Fri, 12 Apr 2024 11:21:51 +0000
Message-ID: <303593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303593
X-GitHub-Login: jinzhongjia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reinstalled nixos on my computer, completely reconfigured it, and found that using plasma6 will install ibus for me, but plasma5 will not！

I checked the source code and it seems that a certain package depends on ibus.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303593
