From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gscan2pdf`: can not open Edit->Preferences
Date: Tue, 25 Jun 2024 19:00:56 +0000
Message-ID: <292991.c2189756719@nixpkgs.nixlore.dev>
In-Reply-To: <292991@nixpkgs.nixlore.dev>
References: <292991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292991#issuecomment-2189756719
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same for me on KDE on current master with v2.13.2:
```
(net.sourceforge.gscan2pdf:269719): Gtk-CRITICAL **: 21:00:07.429: gtk_spin_button_new_with_range: assertion 'step != 0.0' failed
```

EDIT: Upstream seems to be ware of the issue:
https://sourceforge.net/p/gscan2pdf/bugs/429/
