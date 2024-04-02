From: "MordragT" <MordragT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth is broken after update
Date: Tue, 02 Apr 2024 07:26:23 +0000
Message-ID: <300737.c2031259667@nixpkgs.nixlore.dev>
In-Reply-To: <300737@nixpkgs.nixlore.dev>
References: <300737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300737#issuecomment-2031259667
X-GitHub-Login: MordragT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can confirm, seems to be that old bug has resurfaced? https://bugzilla.kernel.org/show_bug.cgi?id=215167 Might be a regression in linux-firmware
> 
> EDIT: to restore functionality of your bluetooth, you may have to powercycle your PSU, seems like in latest kernel/firmware there is some bug that completely bricks the bluetooth until you powercycle it

Can confirm that after powercycle it is working again. Thank you!
