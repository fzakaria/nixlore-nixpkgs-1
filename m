From: "stelcodes" <stelcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Linux stable ext4 data corruption bug in kernel < 6.1.66
Date: Thu, 14 Dec 2023 03:39:56 +0000
Message-ID: <273375.c1855076714@nixpkgs.nixlore.dev>
In-Reply-To: <273375@nixpkgs.nixlore.dev>
References: <273375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273375#issuecomment-1855076714
X-GitHub-Login: stelcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the realtime kernel from the `6.1` branch still contains this bug?

https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/linux-rt-6.1.nix

Made an issue: #274136
