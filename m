From: "cynicsketch" <cynicsketch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: apparmor-d
Date: Fri, 02 Aug 2024 00:10:20 +0000
Message-ID: <331645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331645
X-GitHub-Login: cynicsketch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Full set of AppArmor profiles (~ 1500 profiles)

**Metadata**

* homepage URL: https://apparmor.pujol.io/
* source URL: https://github.com/roddhjav/apparmor.d
* license: gpl2
* platforms: linux

---

Note: Should be built in [enforce mode](https://apparmor.pujol.io/enforce/), since there's no point to installing MAC profiles that don't actually confine anything. We don't need to worry about "breaking the system on the initial install" since a user can just go back to the previous generation if things break.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331645
