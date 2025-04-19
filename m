From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z-library-desktop: init at 3.1.0
Date: Sat, 19 Apr 2025 17:14:09 +0000
Message-ID: <399610.c2816788323@nixpkgs.nixlore.dev>
In-Reply-To: <399610@nixpkgs.nixlore.dev>
References: <399610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399610#issuecomment-2816788323
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, narrowed it down a bit. 

I forgot to mention that the original test was in a Niri session.

Just installed it in an Archlinux distrobox via the AUR and yep, FileChooser works as expected.

In GNOME it works with both this derivation, started from the nixpkgs-review environment, and with the distrobox/Arch package.
