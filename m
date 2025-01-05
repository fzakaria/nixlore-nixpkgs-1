From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wpa_supplicant: finetune service dependencies
Date: Sun, 05 Jan 2025 12:46:42 +0000
Message-ID: <366953.c2571614837@nixpkgs.nixlore.dev>
In-Reply-To: <366953@nixpkgs.nixlore.dev>
References: <366953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366953#issuecomment-2571614837
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To me personally systemctl stop not working is much less of a concern than networking not coming up at all ever again in the off-chance the WiFi card was not plugged in. I imagine there could be another way to reconcile the two

Just don't use `UpheldBy=`? A udev rule is enough to start the service when the device is plugged in. See https://github.com/NixOS/nixpkgs/pull/360092#issuecomment-2516981260
