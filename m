From: "xieve" <xieve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: automatic-ripping-machine
Date: Mon, 28 Jul 2025 10:06:37 +0000
Message-ID: <370710.c3126505574@nixpkgs.nixlore.dev>
In-Reply-To: <370710@nixpkgs.nixlore.dev>
References: <370710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370710#issuecomment-3126505574
X-GitHub-Login: xieve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried using your module but I can't seem to get it working, where are the log files expected to be? nothing is created in `/var/log/arm`, `/var/lib/arm`

`/var/log/arm` should be where the logs for the rips go, it seems that currently the main log isn't being written to a separate file but you can access it via `journalctl -xeu armui.service`. If you're still having issues, feel free to open an issue at [xieve/automatic-ripping-machine](https://github.com/xieve/automatic-ripping-machine/issues), I've now enabled them.
