From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-rpi: 6.6 kernel causes boot loop on Raspberry Pi 4
Date: Wed, 31 Jul 2024 09:23:08 +0000
Message-ID: <325473.c2260062605@nixpkgs.nixlore.dev>
In-Reply-To: <325473@nixpkgs.nixlore.dev>
References: <325473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325473#issuecomment-2260062605
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Managed to find a very old UART usb but I'm rather confused, I don't think the corruption is because of the UART connector nor the pins.~~

~~The log file contains two boots; one initial boot and a second one because of the bootloop.
[ttyUSB0.log](https://github.com/user-attachments/files/16439234/ttyUSB0.log)~~

Managed to find another UART usb that doesn't cause corruption. Is there a way to make it more verbose?
[ttyUSB0.log](https://github.com/user-attachments/files/16439341/ttyUSB0.log)
