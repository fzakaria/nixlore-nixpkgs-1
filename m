From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC tests failing on `aarch64-linux`
Date: Thu, 24 Apr 2025 16:19:35 +0000
Message-ID: <401485.c2828190293@nixpkgs.nixlore.dev>
In-Reply-To: <401485@nixpkgs.nixlore.dev>
References: <401485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401485#issuecomment-2828190293
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the `virtio-gpu-gl` device is used, the greeter and session initialize properly. Without that, the greeter/session (depending on if autologin is enabled) keep crashing. Thankfully, this is not a fault in our packaging. The same is reproducible with an ISO of the COSMIC Spin of Fedora.

I've verified this behaviour on my RK3588-based Rock 5 Model B and an M4 Mac Mini (via UTM).
