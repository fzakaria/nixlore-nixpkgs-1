From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sd-card: enable Raspberry Pi's mini UART console
Date: Mon, 29 Apr 2024 21:31:02 +0000
Message-ID: <306814.c2083711846@nixpkgs.nixlore.dev>
In-Reply-To: <306814@nixpkgs.nixlore.dev>
References: <306814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306814#issuecomment-2083711846
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've changed the order to also allow kernel messages to be printed to the serial console.

This may break for other systems where `tty0` is the serial console. All in all, it is more common than `tty1`.
