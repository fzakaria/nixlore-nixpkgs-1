From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wpa_supplicant: finetune service dependencies
Date: Sun, 05 Jan 2025 13:04:51 +0000
Message-ID: <366953.c2571620166@nixpkgs.nixlore.dev>
In-Reply-To: <366953@nixpkgs.nixlore.dev>
References: <366953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366953#issuecomment-2571620166
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A udev rule is enough to start the service when the device is plugged in

Sounds like a reasonable approach (so long as the units drop `WantedBy = ["multi-user.target"]`), but this is also going to be something for you all to explore :)
