From: "lonyelon" <lonyelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8852au: 70bdde2 -> 5894bc6
Date: Thu, 02 May 2024 20:53:38 +0000
Message-ID: <308613.c2091539642@nixpkgs.nixlore.dev>
In-Reply-To: <308613@nixpkgs.nixlore.dev>
References: <308613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308613#issuecomment-2091539642
X-GitHub-Login: lonyelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now we know why it was breaking in newer kernels lol.

The `usbdrv_wrap` was replaced with a `device_driver` in the `usb_driver` struct.
