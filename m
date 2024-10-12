From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire-pulse.service does not activate from its socket
Date: Sat, 12 Oct 2024 21:59:54 +0000
Message-ID: <348155.c2408711400@nixpkgs.nixlore.dev>
In-Reply-To: <348155@nixpkgs.nixlore.dev>
References: <348155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348155#issuecomment-2408711400
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From perusing `journalctl --user`, it seems that the service activates very early on my older configuration. This entry "Started PipeWire PulseAudio" is not available anywhere on my newer configuration.

```
Oct 12 17:54:29 LAPTOP-3DT4F02 dbus-daemon[1821]: [session uid=1000 pid=1821] Activating via systemd: service name='org.freedesktop.impl.portal.desktop.wlr' unit='xdg-desktop-portal-wlr.serv>
Oct 12 17:54:29 LAPTOP-3DT4F02 systemd[1725]: Starting Portal service (wlroots implementation)...
Oct 12 17:54:29 LAPTOP-3DT4F02 systemd[1725]: Started PipeWire Multimedia Service.
Oct 12 17:54:29 LAPTOP-3DT4F02 systemd[1725]: Started Multimedia Service Session Manager.
Oct 12 17:54:29 LAPTOP-3DT4F02 dbus-daemon[1821]: [session uid=1000 pid=1821] Successfully activated service 'org.freedesktop.impl.portal.desktop.wlr'
Oct 12 17:54:29 LAPTOP-3DT4F02 systemd[1725]: Started Portal service (wlroots implementation).
Oct 12 17:54:29 LAPTOP-3DT4F02 dbus-daemon[1821]: [session uid=1000 pid=1821] Successfully activated service 'org.freedesktop.portal.Desktop'
Oct 12 17:54:29 LAPTOP-3DT4F02 systemd[1725]: Started Portal service.
Oct 12 17:54:29 LAPTOP-3DT4F02 systemd[1725]: Started PipeWire PulseAudio.
```
