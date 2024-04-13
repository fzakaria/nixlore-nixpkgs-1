From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hyprland: Add systemd.setPath.enable option to include system and user bin directory in PATH
Date: Sat, 13 Apr 2024 13:47:59 +0000
Message-ID: <298896.c2053651875@nixpkgs.nixlore.dev>
In-Reply-To: <298896@nixpkgs.nixlore.dev>
References: <298896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298896#issuecomment-2053651875
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this was merged i get the following:
```
$ kitty sh hx                                                                                                                               
[104 15:36:23.528696] [glfw error 65544]: process_desktop_settings: failed with error: [org.freedesktop.DBus.Error.UnknownMethod] No such interface “org.freedesktop.portal.Settings” on object at path /org/freedesktop/portal/desktop
```
It worked fine before. Might this be caused by this PR or is this unrelated?
