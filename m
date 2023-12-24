From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphite Theme does not apply in XFCE environment
Date: Sun, 24 Dec 2023 09:30:54 +0000
Message-ID: <276349.c1868473545@nixpkgs.nixlore.dev>
In-Reply-To: <276349@nixpkgs.nixlore.dev>
References: <276349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276349#issuecomment-1868473545
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way to set GTK themes with no home-manager?

A forced but not recommended method is to use `GTK_THEME`. You can also try adding in /etc/gtk-3.0/settings.ini:
```ini
[Settings]
gtk-theme-name = <Your theme>
```
But I'm not sure if that works.
