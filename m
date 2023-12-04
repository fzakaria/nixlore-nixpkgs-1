From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_picoscope:_7.0.100-1r11387_=E2=86=92_7.1.17-1r1?= =?utf-8?q?7318?=
Date: Mon, 04 Dec 2023 08:51:42 +0000
Message-ID: <268283.c1838091825@nixpkgs.nixlore.dev>
In-Reply-To: <268283@nixpkgs.nixlore.dev>
References: <268283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268283#issuecomment-1838091825
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TelepathicWalrus Can you share which hardware you tested this with? Since some update on picoscope 7, I always get a generic "unsupported device" and can only select the demo device. Originally thought it was some setup problem on my machine, but I got the same problem on a different nixos machine (and also when packaging for our embedded YOCTO environment) but using the C-API or the old picoscope6 version works. I've tested with a ps3000, ps4000a and a ps5000, all without luck. I've already asked on the picoscope forum, but they seem to be put off by the /nix/store paths: https://www.picotech.com/support/topic42556.html so I'd be interested in what might be different on a system where it is working :)
