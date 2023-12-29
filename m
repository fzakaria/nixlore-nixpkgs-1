From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.loader.timeout does not work with systemd-boot
Date: Fri, 29 Dec 2023 01:16:19 +0000
Message-ID: <266147.c1871658528@nixpkgs.nixlore.dev>
In-Reply-To: <266147@nixpkgs.nixlore.dev>
References: <266147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266147#issuecomment-1871658528
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we have enough information to reproduce your issue. A number of machines rely on `systemd-boot` timers to reboot unattended (including the `systemd-boot` NixOS tests) and they seem to work correctly.
