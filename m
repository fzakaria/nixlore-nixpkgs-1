From: "nPrevail" <nPrevail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix channel 23.11: bluez and bluezFull conflict
Date: Tue, 02 Jan 2024 19:19:57 +0000
Message-ID: <276508.c1874443763@nixpkgs.nixlore.dev>
In-Reply-To: <276508@nixpkgs.nixlore.dev>
References: <276508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276508#issuecomment-1874443763
X-GitHub-Login: nPrevail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can add to your report, PS5 controllers are also not working since 23.11 update. I also was using bluezFull in 23.05 for the same issue you are describing.
> 
> Bluman does not report sixaxis plugin running, and configure flags seems to be in place `--enable-sixaxis` https://github.com/NixOS/nixpkgs/blob/9dd7699928e26c3c00d5d46811f1358524081062/pkgs/os-specific/linux/bluez/default.nix#L88C20-L88C20

@lyoneel 

So, I conducted additional testing, and here's the weird thing: after pairing a PS4 controller, (as expected) the PS4 controller pairs but doesn't stay connected. However, if I reboot the computer, the controller connects to the computer via Bluetooth and functions correctly. 

This is quite an annoying situation, that in order to connect a single bluetooth controller, I have always have to reboot.

So, it's still an issue. You're welcome to add my issue to your list, but I would also appreciate it if you could include this comment as well.

Thank you for your suggestion!
