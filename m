From: "Cloudef" <Cloudef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth is broken after update
Date: Tue, 02 Apr 2024 04:46:52 +0000
Message-ID: <300737.c2031076529@nixpkgs.nixlore.dev>
In-Reply-To: <300737@nixpkgs.nixlore.dev>
References: <300737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300737#issuecomment-2031076529
X-GitHub-Login: Cloudef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm, seems to be that old bug has resurfaced?
https://bugzilla.kernel.org/show_bug.cgi?id=215167
Might be a regression in linux-firmware

EDIT: to restore functionality of your bluetooth, you may have to powercycle your PSU, seems like in latest kernel/firmware there is some bug that completely bricks the bluetooth until you powercycle it

EDIT2: new issue here https://bugzilla.kernel.org/show_bug.cgi?id=218416
