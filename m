From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyqt6: fix support for dbus-python
Date: Wed, 12 Mar 2025 12:55:46 +0000
Message-ID: <389179.c2717798118@nixpkgs.nixlore.dev>
In-Reply-To: <389179@nixpkgs.nixlore.dev>
References: <389179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389179#issuecomment-2717798118
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do we know the patch works?

My bad for not mentioning that.
If you build this locally, you can find a file named `lib/python3.12/site-packages/dbus/mainloop/pyqt6.abi3.so`, which won't exist without this patch.
I've also tested this with firewalld (firewall-applet, see more at https://git.sr.ht/~prince213/firewalld-nix) and it works without error.
