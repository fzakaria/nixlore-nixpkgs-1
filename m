From: "zackattackz" <zackattackz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: deprecate pkgs.light?
Date: Fri, 08 Nov 2024 06:01:12 +0000
Message-ID: <354405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354405
X-GitHub-Login: zackattackz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`pkgs.light` had it's source moved to a gitlab mirror recently as per #344482

This is due to the original repo being deleted, because the original author decided to. Furthermore, the program seems to be maintainer-less, unless it is confirmed that the gitlab user hosting the mirror, dpeukert, is going to be doing this.

I'm not sure of nixpkgs' protocol for this situation, but I feel as though unless further information about a maintainer is obtained, the package should be deprecated and removed at some point.

See these sources for more information on the subject:
https://bugs.gentoo.org/937027 - Gentoo bugzilla discussion on the matter.
https://aur.archlinux.org/packages/light?O=10#comment-957514 - original author (supposing this is their account, I'm unsure if it is for sure) confirming the deletion and lack of maintainer.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354405
