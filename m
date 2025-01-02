From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wpa_supplicant: finetune service dependencies
Date: Thu, 02 Jan 2025 20:36:10 +0000
Message-ID: <366953.c2568346948@nixpkgs.nixlore.dev>
In-Reply-To: <366953@nixpkgs.nixlore.dev>
References: <366953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366953#issuecomment-2568346948
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With these in place if I boot the system without the antenna plugged in -- it doesn't hang waiting for the antenna anymore. Plugging the usb thingy in immediately starts the associated supplicant. Unplugging it similarly stops it pretty much right away. Booting with the antenna plugged in starts the wpa_supplicant during boot (right after the device gets configured.)

Very interesting, I didn't know it was possible. I'll do some testing on my own.
Thank you for pinging me.
