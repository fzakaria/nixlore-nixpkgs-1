From: "discapes" <discapes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk4 dark theme broken since upgrade to 23.11
Date: Thu, 04 Jul 2024 19:04:16 +0000
Message-ID: <274554.c2209468083@nixpkgs.nixlore.dev>
In-Reply-To: <274554@nixpkgs.nixlore.dev>
References: <274554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274554#issuecomment-2209468083
X-GitHub-Login: discapes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can test the portal manually with 
```
dbus-send --print-reply --dest=org.freedesktop.portal.Desktop /org/freedesktop/portal/desktop org.freedesktop.portal.Settings.Read "string:org.freedesktop.appearance"  "string:color-scheme"
```
Also use `systemctl --user status xdg-desktop-portal-gtk` to verify the service is started.
