From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brscan5's udev rule contains deprecated key "SYSFS"
Date: Sun, 04 Aug 2024 18:26:44 +0000
Message-ID: <332307.c2267629097@nixpkgs.nixlore.dev>
In-Reply-To: <332307@nixpkgs.nixlore.dev>
References: <332307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332307#issuecomment-2267629097
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't believe this is causing systemd-udev to fail, but does cause an error message in the logs.

On my system, `systemctl status systemd-udevd` shows the service is `active (running)`. I do see those errors in the journal as well.
