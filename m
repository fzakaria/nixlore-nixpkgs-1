From: "nadrog" <nadrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Settings no longer shows the Remote Desktop settings
Date: Wed, 01 Jan 2025 17:42:06 +0000
Message-ID: <361163.c2567091082@nixpkgs.nixlore.dev>
In-Reply-To: <361163@nixpkgs.nixlore.dev>
References: <361163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361163#issuecomment-2567091082
X-GitHub-Login: nadrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the meanwhile, you should be able to set it up using `grdctl` CLI program.

If by "using grdctl", one should use `sudo grdctl --system rdp enable`, then this can't work as it would need to change readonly files. I get the following:

```
Could not enable system service:
Failed to enable gnome-remote-desktop.service: GDBus.Error:System.Error.EROFS: File /etc/systemd/system/graphical.target.wants/gnome-remote-desktop.service: Read-only file system
```

Am I doing something wrong?
