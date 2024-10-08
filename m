From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: xp-pen-tablet
Date: Tue, 08 Oct 2024 12:00:42 +0000
Message-ID: <347116.c2399649418@nixpkgs.nixlore.dev>
In-Reply-To: <347116@nixpkgs.nixlore.dev>
References: <347116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347116#issuecomment-2399649418
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until someone packages it, you may want to try an open source alternative: OpenTabletDriver.

It supports [these](https://opentabletdriver.net/Tablets?search=xp-pen) XP-Pen devices.

To try it, put `hardware.opentabletdriver.enable = true;` in your config, rebuild and reboot.
