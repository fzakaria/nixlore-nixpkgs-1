From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Mon, 19 May 2025 23:37:34 +0000
Message-ID: <386514.c2892514205@nixpkgs.nixlore.dev>
In-Reply-To: <386514@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#issuecomment-2892514205
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure where is currently the right place to report this, but one issue I've found with the new GNOME 48 package is that I'm unable to start Orca in the greeter using the Alt+Super+S shortcut. This shortcut should be toggling the screenreader on and off, accompanied by the respective spoken alerts.

Check and see if you're getting a traceback in the logs that looks like this one: 

https://bugzilla.redhat.com/show_bug.cgi?id=2355310
https://gitlab.gnome.org/GNOME/gnome-control-center/-/issues/3444

It would be best to open up a new issue for this.
