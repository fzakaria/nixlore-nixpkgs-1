From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasmashell needs long to start (Plasma6)
Date: Tue, 12 Mar 2024 09:33:02 +0000
Message-ID: <294595.c1991164591@nixpkgs.nixlore.dev>
In-Reply-To: <294595@nixpkgs.nixlore.dev>
References: <294595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294595#issuecomment-1991164591
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think those snippets are suspicous:

```
Mär 10 00:55:10 Ni plasmashell[3380]: kde.plasmashell: Aborting shell load: The activity manager daemon (kactivitymanagerd) is not running.
Mär 10 00:55:10 Ni plasmashell[3380]: kde.plasmashell: If this Plasma has been installed into a custom prefix, verify that its D-Bus services dir is known to the system>
```

but the biggest time gap is before:

```
Mär 10 00:55:36 Ni plasmashell[3380]: qt.dbus.integration: Could not connect "org.cups.cupsd.Notifier" to PrinterFinishingsChanged(QString, QString, QString, uint, QStr>
```
