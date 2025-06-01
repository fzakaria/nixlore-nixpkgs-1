From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinysparql: remove systemd and dbus dependencies
Date: Sun, 01 Jun 2025 13:06:45 +0000
Message-ID: <412935.c2927205811@nixpkgs.nixlore.dev>
In-Reply-To: <412935@nixpkgs.nixlore.dev>
References: <412935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412935#issuecomment-2927205811
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We only disable it on non-Linux, we are not setting the paths, so it will error out:

https://github.com/GNOME/tinysparql/blob/8b3ceebb90dcd0d874485fbe46234e26213b6309/meson.build#L297
