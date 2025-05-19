From: "RastislavKish" <RastislavKish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Mon, 19 May 2025 23:20:56 +0000
Message-ID: <386514.c2892495839@nixpkgs.nixlore.dev>
In-Reply-To: <386514@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#issuecomment-2892495839
X-GitHub-Login: RastislavKish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure where is currently the right place to report this, but one issue I've found with the new GNOME 48 package is that I'm unable to start Orca in the greeter using the Alt+Super+S shortcut. This shortcut should be toggling the screenreader on and off, accompanied by the respective spoken alerts.

One common reason for this is audio access issue, i.e. the shortcut actually works, but the screenreader is unable to produce sound under the greeter.

After logging in, everything seems to be okay.

Note this works as expected in Fedora workstation and Arch, so should be packaging related.

Would it be possible to fix this issue?

Amazing job btw, I'm testing the 25.05 beta and it works really nice!
