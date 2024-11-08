From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XWayland failing to start/Sway 1.10 crashing on latest nixos-unstable
Date: Fri, 08 Nov 2024 08:03:00 +0000
Message-ID: <354210.c2464000569@nixpkgs.nixlore.dev>
In-Reply-To: <354210@nixpkgs.nixlore.dev>
References: <354210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354210#issuecomment-2464000569
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> possibly related to https://github.com/NixOS/nixpkgs/issues/352725

likely unrelated, because you state that you "noticed that no `XWayland` process is running"; but in my issue i noticed that the `Xwayland` process stayed around after terminating `xwayland-satellite`. so when bisecting the issue, i had to include `kill -9 Xwayland` to not just spawn arbitrarily many Xwayland instances.
