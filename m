From: "sjamaan" <sjamaan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox "toast" desktop notifications don't draw properly
Date: Thu, 28 Mar 2024 08:26:42 +0000
Message-ID: <288236.c2024657090@nixpkgs.nixlore.dev>
In-Reply-To: <288236@nixpkgs.nixlore.dev>
References: <288236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288236#issuecomment-2024657090
X-GitHub-Login: sjamaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That command doesn't work for me:
```
$ busctl --user call org.freedesktop.DBus /org/freedesktop/DBus org.freedesktop.DBus GetConnectionUnixProcessID s org.freedesktop.Notifications
Call failed: Could not get PID of name 'org.freedesktop.Notifications': no such name
```
