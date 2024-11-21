From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wootility: 4.6.21 -> 4.7.2; wooting-udev-rules: update to latest recommended rules
Date: Thu, 21 Nov 2024 10:21:13 +0000
Message-ID: <357836.c2490715893@nixpkgs.nixlore.dev>
In-Reply-To: <357836@nixpkgs.nixlore.dev>
References: <357836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357836#issuecomment-2490715893
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing. The udev rules are more general than before, all ATTRS{idVendor}=="03eb" matches are still there, and the matches for ATTRS{idVendor}=="31e3" are no longer restricted to any product so matches all products for that vendor (which is Wooting).
The source is their official help page, which was also the source for the rules before:
https://help.wooting.io/article/147-configuring-device-access-for-wootility-under-linux-udev-rules
