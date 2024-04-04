From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox does not use dbus notifications under wayland
Date: Thu, 04 Apr 2024 00:02:51 +0000
Message-ID: <301362.c2035828082@nixpkgs.nixlore.dev>
In-Reply-To: <301362@nixpkgs.nixlore.dev>
References: <301362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301362#issuecomment-2035828082
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ busctl --user call org.freedesktop.DBus /org/freedesktop/DBus org.freedesktop.DBus GetConnectionUnixProcessID s org.freedesktop.Notifications
u 705256
$ ps -p 705256
    PID TTY          TIME CMD
 705256 pts/21   00:00:00 .mako-wrapped
```

mako is running.

does sway autostart for you?  mine doesn't, i think there's something subtly wrong with my config.
