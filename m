From: "xddxdd" <xddxdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-rpi: 6.6 kernel causes boot loop on Raspberry Pi 4
Date: Sat, 11 Jan 2025 07:14:32 +0000
Message-ID: <325473.c2585128525@nixpkgs.nixlore.dev>
In-Reply-To: <325473@nixpkgs.nixlore.dev>
References: <325473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325473#issuecomment-2585128525
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After additional testing, I found that the boot loop on my RPi4 is caused by enabling `systemd.watchdog` options. After disabling these options the issue went away.
