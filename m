From: "anotherhadi" <anotherhadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.power-profiles-daemon.enable install the daemon but does not start on pc startup
Date: Sat, 05 Apr 2025 20:24:36 +0000
Message-ID: <342989.c2781082202@nixpkgs.nixlore.dev>
In-Reply-To: <342989@nixpkgs.nixlore.dev>
References: <342989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342989#issuecomment-2781082202
X-GitHub-Login: anotherhadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The module installs the package and hooks it into dbus, udev, and systemd, but it doesn't create a systemd unit that keeps the daemon running continuously. Power-profiles-daemon is designed to be launched via dbus activation on demand, so it won't appear as "running" all the time.
