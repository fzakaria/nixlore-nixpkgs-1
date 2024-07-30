From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FIDO2 LUKS using systemd-cryptenroll is broken
Date: Tue, 30 Jul 2024 12:38:20 +0000
Message-ID: <329135.c2258251107@nixpkgs.nixlore.dev>
In-Reply-To: <329135@nixpkgs.nixlore.dev>
References: <329135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329135#issuecomment-2258251107
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a chance we can add a NixOS test for this using https://www.qemu.org/docs/master/system/devices/usb-u2f.html#u2f-emulated, similar to how we test cryptenroll with a vTPM?
