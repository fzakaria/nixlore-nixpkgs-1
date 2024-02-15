From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel regression: keyboard issue with 6.6.13 and higher
Date: Thu, 15 Feb 2024 18:57:27 +0000
Message-ID: <286044.c1946969734@nixpkgs.nixlore.dev>
In-Reply-To: <286044@nixpkgs.nixlore.dev>
References: <286044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286044#issuecomment-1946969734
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Previously discussed:  [\[SOLVED\] Laptop keyboard stopped working after suspend in 6.6.13/6.7.0 / Kernel & Hardware / Arch Linux Forums](https://bbs.archlinux.org/viewtopic.php?id=292203)
* Main bug: [218424 – commit 274333f8 breaks some laptop keyboard after resume from suspend](https://bugzilla.kernel.org/show_bug.cgi?id=218424)
* Patch thread: [Re: \[PATCH regression fix 0/2\] Input: atkbd - Fix Dell XPS 13 line suspend/resume regression - Dmitry Torokhov](https://lore.kernel.org/linux-input/Zbx1xA5FK_c8EEmm@google.com/)
