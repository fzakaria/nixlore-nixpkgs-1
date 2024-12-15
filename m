From: "cician" <cician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth not working on latest nixos-unstable commit
Date: Sun, 15 Dec 2024 20:00:07 +0000
Message-ID: <346443.c2544032175@nixpkgs.nixlore.dev>
In-Reply-To: <346443@nixpkgs.nixlore.dev>
References: <346443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346443#issuecomment-2544032175
X-GitHub-Login: cician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just an update on my situation. I updated to Linux 6.12.4, which is the current LTS. Issues persist exactly as on Linux 6.11.10 with my built-in MEDIATEK controller, both disconnecting and codec availability. I've connected a BT adapter dongle and everything works as expected with same headsets. Meaning it's specific to Mediatek driver in the kernel in my case. I had to enable blueman to switch between BT controllers, since I can't do it from usual KDE Plasma UI I use otherwise.
