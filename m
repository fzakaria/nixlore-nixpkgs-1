From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-calculator: add itself to wrapper path
Date: Sun, 26 Nov 2023 22:31:11 +0000
Message-ID: <269258.c1826916228@nixpkgs.nixlore.dev>
In-Reply-To: <269258@nixpkgs.nixlore.dev>
References: <269258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269258#issuecomment-1826916228
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I'm not sure whether this is strictly necessary, or if you're experiencing some other issue?

Yup, I do. Calculator search provider just doesn't work, and spews errors!)

```
Nov 27 02:41:17 eris .gnome-calculat[553224]: search-provider.vala:117: Failed to spawn Calculator: Failed to execute child process “gnome-calculator” (No such file or directory)
Nov 27 02:41:17 eris .gnome-shell-wr[100772]: Received error from D-Bus search provider org.gnome.Calculator.desktop: Gio.DBusError: GDBus.Error:org.freedesktop.DBus.Error.Spawn.Failed: Failed to execute child process “gnome-calculator” (No such file or directory)
```

What exactly adds it to your path? Mine is being launched in pretty much empty environment.
