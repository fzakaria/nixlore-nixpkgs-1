From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Direct firmware load for mediatek/BT_RAM_CODE_MT7961_1a_2_hdr.bin failed with error -2
Date: Mon, 19 Aug 2024 07:52:53 +0000
Message-ID: <315103.c2295898341@nixpkgs.nixlore.dev>
In-Reply-To: <315103@nixpkgs.nixlore.dev>
References: <315103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315103#issuecomment-2295898341
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the offending file on the linux-firmware repo. It was last updated 3 weeks ago, should we try just updating it in nixpkgs? https://gitlab.com/kernel-firmware/linux-firmware/-/commits/main/mediatek/BT_RAM_CODE_MT7961_1_2_hdr.bin?ref_type=heads
