From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Sun, 01 Sep 2024 09:09:07 +0000
Message-ID: <310474.c2323245531@nixpkgs.nixlore.dev>
In-Reply-To: <310474@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#issuecomment-2323245531
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am now getting the following warning:
```
sudo journalctl -xeu todeskd.service
nixos systemd[1]: Started ToDesk Daemon Service.
░░ Subject: A start job for unit todeskd.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ A start job for unit todeskd.service has finished successfully.
░░
░░ The job identifier is 76.
Sep 01 11:06:54 nixos pulseaudio[940]: [pulseaudio] main.c: This program is not intended to be run as root (unless --system is specified).
Sep 01 11:06:54 nixos pulseaudio[940]: [autospawn] core-util.c: Failed to create secure directory (/root/.config/pulse): No such file or directory
Sep 01 11:06:54 nixos pulseaudio[940]: [autospawn] lock-autospawn.c: Cannot access autospawn lock.
Sep 01 11:06:54 nixos pulseaudio[940]: [pulseaudio] main.c: Failed to acquire autospawn lock
```

This does not hinder the service, though.

Also, when running `todesk` in a terminal, nothing happens. So there should be a help message to run `todesk desktop`.
