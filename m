From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Thu, 13 Mar 2025 02:01:18 +0000
Message-ID: <287923.c2719560460@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2719560460
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The PR description still gives an example of the alternative webui 🙂. Only difference is that MayRedwood uses the packaged vuetorrent instead of the zip.

lul yeah thats the addition I thought I made.

> However, my download folder is outside of `/var/lib/qBittorrent`. If someone wants to use the default download location within `/var/lib/qBittorrent` they will not be able to access it with their user, even if they're part of the group. Reason for this is that `/var/lib/qBittorrent` has 700 permissions. Wouldn't it make more sense to use the [default 755 StateDirectory permission](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectoryMode=)?

yep, another good change to make as far as i can remember, 700 was likely just for the sake of it, though would 750 not be more appropriate or am i missing something
